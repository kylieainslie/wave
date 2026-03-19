# wave

**Methods for Estimating Waning Vaccine-Induced Immunity**

> Development status: early scaffold — functions are stubs, vignettes are outlines.

## Overview

`wave` is an R package and research repository supporting methodological work on
estimating waning vaccine-induced immunity and vaccine effectiveness (VE). The
package brings together survival-based methods, epidemic and transmission models,
immune-kinetics frameworks, and simulation tools under a common interface.

## Research scope

Vaccine-induced immunity wanes over time, yet accurately estimating the rate and
shape of waning from observational data is methodologically challenging. Key
issues include:

- **Depletion of susceptibles**: selective removal of high-risk individuals from
  the unvaccinated pool biases naive VE estimates over time.
- **Time-varying confounding**: health-seeking behaviour, booster uptake, and
  variant emergence all vary with calendar time and vaccination history.
- **Estimand clarity**: waning of infection-blocking vs. severe-disease
  protection have different biological and epidemiological interpretations.
- **Identifiability**: many target parameters are not non-parametrically
  identified from standard surveillance data without auxiliary assumptions.

`wave` aims to make these issues tractable through clean implementations of
candidate estimators, transparent simulation tools for benchmarking, and
long-form methodological documentation.

## Repository structure

```
wave/
├── R/              # Reusable, exported package functions
├── vignettes/      # Polished long-form documents (Quarto)
├── tests/          # Unit and integration tests (testthat)
├── data-raw/       # Scripts to prepare package datasets
├── inst/           # Installed files (example data, CITATION)
└── dev/            # Rough notes, prototypes, scratch work (not shipped)
    ├── notes/      # Reading notes, ideas, and scratch markdown
    ├── figures/    # Draft visuals and concept sketches
    └── prototypes/ # Exploratory scripts before promotion to R/
```

### `R/` — package code

Reusable, documented, and tested functions. Organised by theme:

| File | Contents |
|------|----------|
| `estimate_waning.R` | Core waning-estimation interface |
| `simulate_waning.R` | Data-generating mechanisms for simulation |
| `survival_methods.R` | Survival and time-varying VE estimators |
| `utils.R` | Internal helpers |

### `vignettes/` — polished documents

Long-form write-ups intended for publication or sharing. Rendered as articles
on the pkgdown site. Each vignette covers a distinct methodological theme.

### `dev/` — rough notes and prototypes

Everything that is not ready for the package proper lives here. This includes
reading notes, paper ideas, exploratory scripts, and draft figures. Files in
`dev/` are excluded from the package build.

## Installation

```r
# install.packages("pak")
pak::pak("placeholder/wave")
```

## Development

```r
# Load all functions interactively
devtools::load_all()

# Run tests
devtools::test()

# Build pkgdown site
pkgdown::build_site()
```

## License

MIT
