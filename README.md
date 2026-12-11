# Classical Hypothesis Testing in R: Chi-Square, Z, t, Proportion, Kruskal-Wallis, Wilcoxon, ANOVA and Bootstrap

> A compact reference of the classical tests, each as a runnable script with hypotheses, decision rule and interpretation in comments.

**Language:** R / R Markdown  
**Type:** university coursework & learning portfolio

## Table of contents

- [Overview](#overview)
- [Key features](#key-features)
- [Results & figures](#results--figures)
- [Scripts](#scripts)
- [Repository structure](#repository-structure)
- [File guide](#file-guide)
- [Data](#data)
- [Requirements & setup](#requirements--setup)
- [How to reproduce](#how-to-reproduce)
- [Notes & authorship](#notes--authorship)

## Overview

These scripts were written for statistics quizzes and assignments. Each one states the hypotheses, runs the appropriate test and interprets the result at the 5 % (and sometimes 1 %) significance level - for example *'Since the p-value 0.0001815 < 0.05 we reject H0: vaccination is associated with fewer smallpox cases'*.

## Key features

- Chi-square goodness-of-fit with given probabilities and chi-square test of independence on 2 x k tables.
- Z-test with known sigma (`BSDA::z.test`), one-sample t-test, exact/normal proportion test.
- Non-parametric tests: Kruskal-Wallis across five groups, Wilcoxon rank-sum for two brands.
- ANOVA across three drug groups and a note on when non-parametric methods are appropriate.
- Bootstrap: empirical CDF and percentile confidence interval for a mean (1,000 replications).

## Results & figures

> **About the figures.** All figures were produced by running the code in this repository (or are taken from the rendered HTML reports it contains).

### Resampling and empirical distributions

![Empirical CDF of the small sample used for the bootstrap](images/empirical_cdf_bootstrap_data.png)

*Empirical CDF of the small sample used for the bootstrap.*

![Scatter plot and fitted line from the group quiz (verbal reasoning vs English score)](images/regression_verbal_vs_english.png)

*Scatter plot and fitted line from the group quiz (verbal reasoning vs English score).*

## Scripts

| Script | Test |
|---|---|
| `chi_square_goodness_of_fit.R`, `chi_square_goodness_of_fit_uniform_expected.R`, `chi_square_goodness_of_fit_expected_counts.R` | Chi-square GOF with different expected distributions. |
| `chi_square_test_of_independence.R` | 4 x 2 contingency table. |
| `z_test_known_sigma.R` | `BSDA::z.test` with sigma = 2.5. |
| `t_test_unknown_sigma.R` | One-sample t-test. |
| `proportion_test.R` | `prop.test(5, 20, p = 0.75)`. |
| `kruskal_wallis_five_groups.R` | Kruskal-Wallis on five groups. |
| `group_quiz_chi_square_wilcoxon_regression.R` | Chi-square (vaccination), Wilcoxon (two brands) and regression. |
| `quiz_nonparametric_and_anova_three_drugs.R` | When to use non-parametric tests; ANOVA on three drugs. |
| `bootstrap_confidence_interval.R` | ECDF and `boot.ci(type = "perc")`. |

## Repository structure

```text
Classical-Hypothesis-Testing-Chi-Square-Z-T-Kruskal-Wallis-Wilcoxon-Bootstrap-in-R/
├── data/
│   └── README.md
├── images/
│   ├── empirical_cdf_bootstrap_data.png
│   └── regression_verbal_vs_english.png
├── scripts/
│   ├── bootstrap_confidence_interval.R
│   ├── chi_square_goodness_of_fit.R
│   ├── chi_square_goodness_of_fit_expected_counts.R
│   ├── chi_square_goodness_of_fit_uniform_expected.R
│   ├── chi_square_test_of_independence.R
│   ├── group_quiz_chi_square_wilcoxon_regression.R
│   ├── kruskal_wallis_five_groups.R
│   ├── proportion_test.R
│   ├── quiz_nonparametric_and_anova_three_drugs.R
│   ├── t_test_unknown_sigma.R
│   └── z_test_known_sigma.R
└── install_packages.R
```

## File guide

| File | Description |
|---|---|
| `scripts/bootstrap_confidence_interval.R` | Bootstrap CI. |
| `scripts/chi_square_goodness_of_fit.R` | GOF with probabilities 0.4/0.2/0.2/0.1/0.1. |
| `scripts/chi_square_goodness_of_fit_expected_counts.R` | GOF using expected counts. |
| `scripts/chi_square_goodness_of_fit_uniform_expected.R` | GOF against equal expected counts. |
| `scripts/chi_square_test_of_independence.R` | Independence test. |
| `scripts/group_quiz_chi_square_wilcoxon_regression.R` | Group quiz. |
| `scripts/kruskal_wallis_five_groups.R` | Kruskal-Wallis. |
| `scripts/proportion_test.R` | Proportion test. |
| `scripts/quiz_nonparametric_and_anova_three_drugs.R` | Quiz II. |
| `scripts/t_test_unknown_sigma.R` | t-test. |
| `scripts/z_test_known_sigma.R` | Z-test. |

## Data

All data are small vectors typed inside the scripts.

## Requirements & setup

* R >= 4.2 (RStudio recommended) and, for the notebooks, `rmarkdown`/`knitr`
* CRAN packages used by this repository:

```r
source("install_packages.R")
```

The package list was detected automatically from the `library()` / `require()` calls in the code (`BSDA, boot, reshape2`).

## How to reproduce

1. Clone the repository and open the folder in RStudio (or start R in the project root).
2. Install the packages with `source("install_packages.R")`.
3. Put any required data file in `data/` and update the `read.csv()` / `read_excel()` path near the top of the script or notebook (the original paths pointed to a local computer).
4. Run a script with `source("scripts/<file>.R")` or knit a notebook with `rmarkdown::render("<notebook>.Rmd")`.

## Notes & authorship

* This is university coursework. Some files were written as part of **group work**; the `author` field inside each notebook records who contributed.
* File names were cleaned (spaces, colons, `Untitled*`) to make the repository easier to navigate; file contents are unchanged from the originals.
* Some scripts still contain absolute paths from the original computer and a few small typos from the time of submission.
