# AAL1, AAL2 and AAL3v1 from GIN's published MNI152 volumes
# (https://www.gin.cnrs.fr/en/tools/aal/: aal_for_SPM12.zip,
# aal2_for_SPM12.tar.gz, AAL3v2_for_SPM12.tar.gz unpacked into
# data-raw/source), projected onto fsaverage5 and sliced with the aseg
# ribbon as context. The cerebellar lobules go through SUIT like the other
# volume atlases. Run one version with AAL_VERSIONS=aal2.
library(ggseg.extra)
library(ggseg.formats)

fs_home <- Sys.getenv("FREESURFER_HOME", "/Applications/freesurfer/7.4.1")
Sys.setenv(FREESURFER_HOME = fs_home)
source_dir <- here::here("data-raw", "source")

versions <- list(
  aal1 = list(
    volume = "aal_for_SPM12/ROI_MNI_V4.nii",
    labels = "aal_for_SPM12/ROI_MNI_V4.txt"
  ),
  aal2 = list(volume = "aal/ROI_MNI_V5.nii", labels = "aal/aal2.nii.txt"),
  aal3 = list(
    volume = "AAL3/AAL3v1_1mm.nii.gz",
    labels = "AAL3/AAL3v1_1mm.nii.txt"
  )
)
wanted <- strsplit(Sys.getenv("AAL_VERSIONS", "aal1,aal2,aal3"), ",")[[1]]

# Every release lists three whitespace-separated columns with the name in
# the middle and the voxel value last; AAL3 leaves the value blank on the
# four areas it removed.
read_aal_lut <- function(file, volume) {
  x <- read.table(file, header = FALSE, fill = TRUE, stringsAsFactors = FALSE)
  present <- unique(as.integer(RNifti::readNifti(volume)))
  lut <- data.frame(
    idx = as.integer(x[[3]]),
    label = x[[2]],
    stringsAsFactors = FALSE
  )
  lut <- lut[lut$idx %in% present, ]
  hues <- seq(15, 375, length.out = nrow(lut) + 1)[seq_len(nrow(lut))]
  set.seed(nrow(lut))
  rgb <- grDevices::col2rgb(grDevices::hcl(h = sample(hues), c = 80, l = 60))
  lut$R <- as.integer(rgb["red", ])
  lut$G <- as.integer(rgb["green", ])
  lut$B <- as.integer(rgb["blue", ])
  lut$A <- 0L
  # Typed by name: the anatomical classifier sends thin cortical areas
  # (Olfactory, Heschl, one OFC side) subcortical, and the hippocampus and
  # amygdala reach no fsaverage5 vertex on one side.
  lut$type <- dplyr::case_when(
    grepl("^(Cerebel+um|Vermis)_", lut$label) ~ "cerebellar",
    grepl(
      paste0(
        "^(Caudate|Putamen|Pallidum|Thal|Hippocampus|Amygdala|",
        "N_Acc|VTA|SN_|Red_N|LC_|Raphe)"
      ),
      lut$label
    ) ~ "subcortical",
    .default = "cortical"
  )
  lut
}

build_cerebellar <- function(name, volume, lut) {
  cer <- lut[lut$type %in% "cerebellar", ]
  vol <- RNifti::readNifti(volume)
  arr <- as.array(vol)
  arr[!(arr %in% cer$idx)] <- 0L
  storage.mode(arr) <- "integer"
  mni <- RNifti::asNifti(arr, reference = vol)
  if (RNifti::orientation(mni) != "RAS") {
    RNifti::orientation(mni) <- "RAS"
  }
  mni_file <- tempfile(fileext = ".nii.gz")
  RNifti::writeNifti(mni, mni_file)
  suit_file <- here::here("data-raw", name, "cerebellar_suit.nii.gz")
  dir.create(dirname(suit_file), showWarnings = FALSE, recursive = TRUE)
  transform_mni_to_suit(
    input_volume = mni_file,
    deformation_field = suit_deformation_field(template = "MNI152NLin6AsymC"),
    output_file = suit_file,
    interpolation = "nearest"
  )
  suit <- RNifti::readNifti(suit_file, internal = FALSE)
  suit_arr <- as.array(suit)
  storage.mode(suit_arr) <- "integer"
  RNifti::writeNifti(RNifti::asNifti(suit_arr, reference = suit), suit_file)
  create_cerebellar_from_volume(
    input_volume = suit_file,
    input_lut = cer[, c("idx", "label", "R", "G", "B", "A")],
    atlas_name = paste0(name, "_cer"),
    output_dir = file.path("data-raw", name),
    skip_existing = TRUE,
    cleanup = FALSE
  ) |>
    atlas_polish(keep = 0.1, smoothness = 0.8)
}

# The middle axial and coronal slabs carry most parcels; AAL3's brainstem
# nuclei need a lower slab on top, so slabs are added until nothing is
# undrawn.
keep_covering_views <- function(atlas, start) {
  pg <- atlas_polygons(atlas)
  drawn_in <- lapply(
    setNames(atlas_views(atlas), atlas_views(atlas)),
    function(v) pg$label[vapply(pg$geometry, function(g) v %in% g$view, TRUE)]
  )
  keep <- start
  repeat {
    missing <- setdiff(atlas_labels(atlas), unlist(drawn_in[keep]))
    if (!length(missing)) {
      break
    }
    gain <- vapply(drawn_in, function(x) sum(missing %in% x), 1L)
    gain[keep] <- 0L
    if (max(gain) == 0L) {
      cli::cli_abort("No slab draws {.val {missing}}.")
    }
    keep <- c(keep, names(which.max(gain)))
  }
  atlas_view_keep(atlas, keep)
}

# The colours ggsegAal shipped with (data-raw/palettes/, keyed on the
# display name, so left and right share one colour).
apply_shipped_palette <- function(atlas, name) {
  pal <- read.csv(here::here("data-raw", "palettes", paste0(name, ".csv")))
  core <- atlas_core(atlas)
  colours <- pal$colour[match(core$display, pal$display)]
  if (anyNA(colours)) {
    cli::cli_abort(
      "{name}: no shipped colour for {.val {core$label[is.na(colours)]}}."
    )
  }
  set_atlas_palette(atlas, setNames(colours, core$label))
}

build_version <- function(name, spec) {
  cli::cli_h1(name)
  volume <- file.path(source_dir, spec$volume)
  lut <- read_aal_lut(file.path(source_dir, spec$labels), volume)
  atlases <- create_wholebrain_from_volume(
    input_volume = volume,
    input_lut = lut,
    atlas_name = name,
    output_dir = file.path("data-raw", name),
    projection_opts = list(registration = "header"),
    context_opts = list(silhouette = "aseg"),
    skip_existing = TRUE,
    cleanup = FALSE
  )
  cortical <- atlases$cortical |>
    atlas_polish(keep = 0.4, pattern = context_pattern) |>
    atlas_polish(keep = 0.1, exclude = context_pattern)
  subcortical <- atlases$subcortical |>
    atlas_view_gather() |>
    atlas_simplify(keep = 0.3, exclude = context()) |>
    atlas_smooth(smoothness = 0.4, exclude = context()) |>
    atlas_simplify(keep = 0.7, pattern = context()) |>
    atlas_smooth(smoothness = 0.6, method = "chaikin", pattern = context()) |>
    keep_covering_views(c("axial_2", "coronal_2"))
  lapply(
    list(
      cor = cortical,
      sub = subcortical,
      cer = build_cerebellar(name, volume, lut)
    ),
    apply_shipped_palette,
    name = name
  )
}

sysdata_path <- here::here("R", "sysdata.rda")
sysdata_env <- new.env(parent = emptyenv())
if (file.exists(sysdata_path)) {
  load(sysdata_path, envir = sysdata_env)
}
for (name in wanted) {
  built <- build_version(name, versions[[name]])
  for (part in names(built)) {
    print(built[[part]])
    assign(paste0(".", name, "_", part), built[[part]], envir = sysdata_env)
  }
  save(
    list = ls(sysdata_env, all.names = TRUE),
    envir = sysdata_env,
    file = sysdata_path,
    compress = "xz"
  )
}
