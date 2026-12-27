versions <- list(
  aal1 = list(
    cortical = aal1_cortical,
    subcortical = aal1_subcortical,
    cerebellum = aal1_cerebellum,
    regions = 116
  ),
  aal2 = list(
    cortical = aal2_cortical,
    subcortical = aal2_subcortical,
    cerebellum = aal2_cerebellum,
    regions = 120
  ),
  aal3 = list(
    cortical = aal3_cortical,
    subcortical = aal3_subcortical,
    cerebellum = aal3_cerebellum,
    regions = 166
  )
)

describe("the AAL atlases", {
  it("are ggseg_atlas objects of the right type", {
    for (v in versions) {
      expect_s3_class(v$cortical(), "cortical_atlas")
      expect_s3_class(v$subcortical(), "subcortical_atlas")
      expect_s3_class(v$cerebellum(), "cerebellar_atlas")
    }
  })

  it("carry every region of their release across the three components", {
    for (nm in names(versions)) {
      v <- versions[[nm]]
      n <- length(ggseg.formats::atlas_labels(v$cortical())) +
        length(ggseg.formats::atlas_labels(v$subcortical())) +
        length(ggseg.formats::atlas_labels(v$cerebellum()))
      expect_equal(n, v$regions, info = nm)
    }
  })

  it("draw every region in the views they keep", {
    for (nm in names(versions)) {
      for (part in c("cortical", "subcortical", "cerebellum")) {
        expect_length(
          ggseg.formats::atlas_undrawn(versions[[nm]][[part]]()),
          0
        )
      }
    }
  })

  it("put the eight vermal lobules on the midline", {
    for (nm in names(versions)) {
      core <- ggseg.formats::atlas_core(versions[[nm]]$cerebellum())
      expect_equal(sum(core$hemi == "midline"), 8, info = nm)
      expect_equal(nrow(core), 26, info = nm)
    }
  })

  it("keep the historical accessors", {
    expect_identical(aal(), aal1_cortical())
    expect_identical(aal2(), aal2_cortical())
  })
})
