# data-raw/

Scripts in this directory prepare raw data files for inclusion as package
datasets in `data/`. Raw data should never be edited directly; all
transformations should be scripted here and reproducible.

Naming convention: `prepare-<dataset-name>.R`

Each script should end with a call to `usethis::use_data(..., overwrite = TRUE)`.
