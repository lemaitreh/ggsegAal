# ggsegAAL


<!-- README.qmd is the source file. Render it to README.md with Quarto. -->

# ggsegAAL

**ggsegAAL** provides cortical, subcortical, and cerebellar
representations of the Automated Anatomical Labeling (AAL) atlas family
for the **ggsegverse** ecosystem. This development version extends the
coverage to nine atlas components spanning AAL1, AAL2, and AAL3, with 2D
and 3D data.

> **Development release (3.0.0).** This repository is a proposed update
> to the [ggsegverse ggsegAal
> package](https://github.com/ggsegverse/ggsegAal), not an official
> ggsegverse release. The geometries and labels may differ from previous
> versions. Compatibility should be checked before replacing an existing
> analysis workflow.

## Installation

Until this version is merged upstream, install it from this development
repository:

``` r
# install.packages("remotes")
remotes::install_github("lemaitreh/ggsegAal")
```

The development repository is
[lemaitreh/ggsegAal](https://github.com/lemaitreh/ggsegAal).

``` r
library(ggsegAAL)
library(ggseg.formats)
```

## Available atlases

| Atlas | Cortical | Subcortical | Cerebellum | Anatomical regions |
|:---|:---|:---|:---|---:|
| AAL1 | `aal1_cortical()` | `aal1_subcortical()` | `aal1_cerebellum()` | 82 + 8 + 26 = 116 |
| AAL2 | `aal2_cortical()` | `aal2_subcortical()` | `aal2_cerebellum()` | 86 + 8 + 26 = 120 |
| AAL3 | `aal3_cortical()` | `aal3_subcortical()` | `aal3_cerebellum()` | 90 + 50 + 26 = 166 |

The subcortical 2D representations may include a contextual `Cortex`
label; it is *not* counted as an anatomical subcortical region.

## Two-dimensional visualizations

The following calls plot each component. The cortical atlases are
projected onto fsaverage5; cerebellar representations use SUIT-based
geometry.

### AAL1

``` r
library(ggsegAAL)
library(ggseg.formats)

for (atlas in list(aal1_cortical(), aal1_subcortical(), aal1_cerebellum())) {
  print(plot(atlas))
}
```

       hemi           region                 label          display
    1  left       precentral       lh_Precentral_L       Precentral
    2  left      frontal sup      lh_Frontal_Sup_L      Frontal_Sup
    3  left  frontal sup orb  lh_Frontal_Sup_Orb_L  Frontal_Sup_Orb
    4  left      frontal mid      lh_Frontal_Mid_L      Frontal_Mid
    5  left  frontal mid orb  lh_Frontal_Mid_Orb_L  Frontal_Mid_Orb
    6  left frontal inf oper lh_Frontal_Inf_Oper_L Frontal_Inf_Oper
    7  left  frontal inf tri  lh_Frontal_Inf_Tri_L  Frontal_Inf_Tri
    8  left  frontal inf orb  lh_Frontal_Inf_Orb_L  Frontal_Inf_Orb
    9  left    rolandic oper    lh_Rolandic_Oper_L    Rolandic_Oper
    10 left  supp motor area  lh_Supp_Motor_Area_L  Supp_Motor_Area

        hemi      region         label     display
    1   left hippocampus Hippocampus_L Hippocampus
    2  right hippocampus Hippocampus_R Hippocampus
    3   left    amygdala    Amygdala_L    Amygdala
    4  right    amygdala    Amygdala_R    Amygdala
    5   left     caudate     Caudate_L     Caudate
    6  right     caudate     Caudate_R     Caudate
    7   left     putamen     Putamen_L     Putamen
    8  right     putamen     Putamen_R     Putamen
    9   left    pallidum    Pallidum_L    Pallidum
    10 right    pallidum    Pallidum_R    Pallidum

        hemi          region                 label         display
    1   left cerebelum crus1  left_Cerebelum_Crus1 Cerebelum_Crus1
    2  right cerebelum crus1 right_Cerebelum_Crus1 Cerebelum_Crus1
    3   left cerebelum crus2  left_Cerebelum_Crus2 Cerebelum_Crus2
    4  right cerebelum crus2 right_Cerebelum_Crus2 Cerebelum_Crus2
    5   left     cerebelum 3      left_Cerebelum_3     Cerebelum_3
    6  right     cerebelum 3     right_Cerebelum_3     Cerebelum_3
    7   left   cerebelum 4 5    left_Cerebelum_4_5   Cerebelum_4_5
    8  right   cerebelum 4 5   right_Cerebelum_4_5   Cerebelum_4_5
    9   left     cerebelum 6      left_Cerebelum_6     Cerebelum_6
    10 right     cerebelum 6     right_Cerebelum_6     Cerebelum_6

<div id="fig-aal1-1">

<img src="man/figures/README-fig-aal1-1.png" style="width:100.0%" />

Figure 1: AAL1: cortical, subcortical, and cerebellar components.

</div>

<div id="fig-aal1-2">

<img src="man/figures/README-fig-aal1-2.png" style="width:100.0%" />

Figure 2: AAL1: cortical, subcortical, and cerebellar components.

</div>

<div id="fig-aal1-3">

<img src="man/figures/README-fig-aal1-3.png" style="width:100.0%" />

Figure 3: AAL1: cortical, subcortical, and cerebellar components.

</div>

### AAL2

``` r
for (atlas in list(aal2_cortical(), aal2_subcortical(), aal2_cerebellum())) {
  print(plot(atlas))
}
```

       hemi             region                   label            display
    1  left         precentral         lh_Precentral_L         Precentral
    2  left      frontal sup 2      lh_Frontal_Sup_2_L      Frontal_Sup_2
    3  left      frontal mid 2      lh_Frontal_Mid_2_L      Frontal_Mid_2
    4  left   frontal inf oper   lh_Frontal_Inf_Oper_L   Frontal_Inf_Oper
    5  left    frontal inf tri    lh_Frontal_Inf_Tri_L    Frontal_Inf_Tri
    6  left  frontal inf orb 2  lh_Frontal_Inf_Orb_2_L  Frontal_Inf_Orb_2
    7  left      rolandic oper      lh_Rolandic_Oper_L      Rolandic_Oper
    8  left    supp motor area    lh_Supp_Motor_Area_L    Supp_Motor_Area
    9  left          olfactory          lh_Olfactory_L          Olfactory
    10 left frontal sup medial lh_Frontal_Sup_Medial_L Frontal_Sup_Medial

        hemi      region         label     display
    1   left hippocampus Hippocampus_L Hippocampus
    2  right hippocampus Hippocampus_R Hippocampus
    3   left    amygdala    Amygdala_L    Amygdala
    4  right    amygdala    Amygdala_R    Amygdala
    5   left     caudate     Caudate_L     Caudate
    6  right     caudate     Caudate_R     Caudate
    7   left     putamen     Putamen_L     Putamen
    8  right     putamen     Putamen_R     Putamen
    9   left    pallidum    Pallidum_L    Pallidum
    10 right    pallidum    Pallidum_R    Pallidum

        hemi          region                 label         display
    1   left cerebelum crus1  left_Cerebelum_Crus1 Cerebelum_Crus1
    2  right cerebelum crus1 right_Cerebelum_Crus1 Cerebelum_Crus1
    3   left cerebelum crus2  left_Cerebelum_Crus2 Cerebelum_Crus2
    4  right cerebelum crus2 right_Cerebelum_Crus2 Cerebelum_Crus2
    5   left     cerebelum 3      left_Cerebelum_3     Cerebelum_3
    6  right     cerebelum 3     right_Cerebelum_3     Cerebelum_3
    7   left   cerebelum 4 5    left_Cerebelum_4_5   Cerebelum_4_5
    8  right   cerebelum 4 5   right_Cerebelum_4_5   Cerebelum_4_5
    9   left     cerebelum 6      left_Cerebelum_6     Cerebelum_6
    10 right     cerebelum 6     right_Cerebelum_6     Cerebelum_6

<div id="fig-aal2-1">

<img src="man/figures/README-fig-aal2-1.png" style="width:100.0%" />

Figure 4: AAL2: cortical, subcortical, and cerebellar components.

</div>

<div id="fig-aal2-2">

<img src="man/figures/README-fig-aal2-2.png" style="width:100.0%" />

Figure 5: AAL2: cortical, subcortical, and cerebellar components.

</div>

<div id="fig-aal2-3">

<img src="man/figures/README-fig-aal2-3.png" style="width:100.0%" />

Figure 6: AAL2: cortical, subcortical, and cerebellar components.

</div>

### AAL3

``` r
for (atlas in list(aal3_cortical(), aal3_subcortical(), aal3_cerebellum())) {
  print(plot(atlas))
}
```

       hemi             region                   label            display
    1  left         precentral         lh_Precentral_L         Precentral
    2  left      frontal sup 2      lh_Frontal_Sup_2_L      Frontal_Sup_2
    3  left      frontal mid 2      lh_Frontal_Mid_2_L      Frontal_Mid_2
    4  left   frontal inf oper   lh_Frontal_Inf_Oper_L   Frontal_Inf_Oper
    5  left    frontal inf tri    lh_Frontal_Inf_Tri_L    Frontal_Inf_Tri
    6  left  frontal inf orb 2  lh_Frontal_Inf_Orb_2_L  Frontal_Inf_Orb_2
    7  left      rolandic oper      lh_Rolandic_Oper_L      Rolandic_Oper
    8  left    supp motor area    lh_Supp_Motor_Area_L    Supp_Motor_Area
    9  left          olfactory          lh_Olfactory_L          Olfactory
    10 left frontal sup medial lh_Frontal_Sup_Medial_L Frontal_Sup_Medial

        hemi      region         label     display
    1   left hippocampus Hippocampus_L Hippocampus
    2  right hippocampus Hippocampus_R Hippocampus
    3   left    amygdala    Amygdala_L    Amygdala
    4  right    amygdala    Amygdala_R    Amygdala
    5   left     caudate     Caudate_L     Caudate
    6  right     caudate     Caudate_R     Caudate
    7   left     putamen     Putamen_L     Putamen
    8  right     putamen     Putamen_R     Putamen
    9   left    pallidum    Pallidum_L    Pallidum
    10 right    pallidum    Pallidum_R    Pallidum

        hemi           region                  label          display
    1   left cerebellum crus1  left_Cerebellum_Crus1 Cerebellum_Crus1
    2  right cerebellum crus1 right_Cerebellum_Crus1 Cerebellum_Crus1
    3   left cerebellum crus2  left_Cerebellum_Crus2 Cerebellum_Crus2
    4  right cerebellum crus2 right_Cerebellum_Crus2 Cerebellum_Crus2
    5   left     cerebellum 3      left_Cerebellum_3     Cerebellum_3
    6  right     cerebellum 3     right_Cerebellum_3     Cerebellum_3
    7   left   cerebellum 4 5    left_Cerebellum_4_5   Cerebellum_4_5
    8  right   cerebellum 4 5   right_Cerebellum_4_5   Cerebellum_4_5
    9   left     cerebellum 6      left_Cerebellum_6     Cerebellum_6
    10 right     cerebellum 6     right_Cerebellum_6     Cerebellum_6

<div id="fig-aal3-1">

<img src="man/figures/README-fig-aal3-1.png" style="width:100.0%" />

Figure 7: AAL3: cortical, subcortical, and cerebellar components.

</div>

<div id="fig-aal3-2">

<img src="man/figures/README-fig-aal3-2.png" style="width:100.0%" />

Figure 8: AAL3: cortical, subcortical, and cerebellar components.

</div>

<div id="fig-aal3-3">

<img src="man/figures/README-fig-aal3-3.png" style="width:100.0%" />

Figure 9: AAL3: cortical, subcortical, and cerebellar components.

</div>

## Three-dimensional visualizations

The atlases live on `fsaverage5`, so `ggseg3d::ggseg3d()` renders them
on the standard ggseg meshes with no package-specific helper:

``` r
ggseg3d::ggseg3d(atlas = aal3_cortical())
```

## Compatibility with previous ggsegAAL releases

The original entry points remain available:

``` r
# Original cortical AAL atlas
ggplot() + ggseg::geom_brain(atlas = aal()) + theme_void()

# AAL2 cortical atlas
ggplot() + ggseg::geom_brain(atlas = aal2()) + theme_void()

# Existing AAL3 entry points
for (atlas in list(aal3_cortical(), aal3_subcortical(), aal3_cerebellum())) {
  print(
    ggplot() +
      ggseg::geom_brain(atlas = atlas) +
      theme_void() +
      theme(legend.position = "none")
  )
}
```

Compatibility of **function names** does not guarantee identical vertex
geometry, polygon geometry, color palettes, or region labels across
major versions. Compare outputs before reusing previously derived
region-level results.

## Reproducible construction and quality control

The atlas preparation scripts are available under `data-raw/`. The
distributed package loads previously validated atlas objects; users do
not need FSL or FreeSurfer to run the public accessors.

The package includes structural tests for all nine atlas components and
the expected anatomical region counts. To run checks in the package
source directory:

``` r
# install.packages("devtools")
devtools::test()
devtools::check()
```

## References

- Tzourio-Mazoyer N, et al. (2002). Automated Anatomical Labeling of
  Activations in SPM Using a Macroscopic Anatomical Parcellation of the
  MNI MRI Single-Subject Brain. *NeuroImage*, 15, 273–289.
  [PubMed](https://pubmed.ncbi.nlm.nih.gov/11771995/).
- Rolls ET, Joliot M, Tzourio-Mazoyer N. (2015). Implementation of a new
  parcellation of the orbitofrontal cortex in the automated anatomical
  labeling atlas. *NeuroImage*, 122, 1–5.
  [PubMed](https://pubmed.ncbi.nlm.nih.gov/26241684/).
- Rolls ET, et al. (2020). Automated anatomical labelling atlas 3.
  *NeuroImage*, 206.
  [PubMed](https://pubmed.ncbi.nlm.nih.gov/31521825/).

## Contributing

This is a development implementation intended for review and potential
integration into
[ggsegverse/ggsegAal](https://github.com/ggsegverse/ggsegAal). Please
open issues at
[lemaitreh/ggsegAal](https://github.com/lemaitreh/ggsegAal/issues).
