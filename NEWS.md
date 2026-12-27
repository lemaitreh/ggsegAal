# ggsegAal 4.0.0

- All nine atlases are rebuilt from GIN's published AAL1, AAL2 and AAL3v1
  volumes with the ggseg.extra whole-brain pipeline: cortical parcels
  are projected onto `fsaverage5`, the subcortical atlases sit inside the
  `fsaverage5` cortical ribbon, and the cerebellar regions go through SUIT.
  They are S7 `ggseg_atlas` objects, so `$` access no longer works; use the
  ggseg.formats accessors. Requires ggseg.formats >= 0.0.4.9073
- The hippocampus and amygdala move from the cortical to the subcortical
  atlases, where the `aseg` keeps them
- `ggseg3d_aal()` and the bundled Colin27 meshes are gone: `ggseg3d::ggseg3d()`
  renders the atlases on the standard meshes
- `data-raw/make_atlas.R` builds everything from the public downloads; the
  previous scripts needed the contributor's private colin27 subject
- Cerebellar atlases use `midline` rather than `vermis` for the eight vermal
  regions, per the ggseg.formats hemisphere contract
- CI resolves ggsegverse dependencies from r-universe

# ggsegAal 1.0.0

- Initial release with `aal` atlas as a unified `ggseg_atlas` object
  for the ggseg 2.0 ecosystem.
