# Statistical Hypothesis Testing and Resampling in R

An approachable, runnable collection of R examples for classical hypothesis tests, non-parametric methods, regression, and bootstrap confidence intervals.

**Author:** [Stephen Austine](https://github.com/Stephen-Austine) | **Language:** R | **Level:** Practical, script-first reference

The examples show how to express a statistical question as hypotheses, choose a test that matches the data and study design, run the analysis in R, and interpret the output with appropriate care. Each analysis is a standalone script with its example data defined in the code.

## What you'll find

- Chi-square goodness-of-fit tests for specified, supplied, and uniform expected frequencies.
- A chi-square test of independence for contingency tables.
- One-sample z, one-sample t, and one-proportion tests.
- Kruskal-Wallis, Wilcoxon rank-sum, and sign tests.
- One-way ANOVA and a paired t-test.
- A simple linear regression example with a plotted fitted line.
- An empirical cumulative distribution function (ECDF) and a percentile bootstrap confidence interval.
- Small, self-contained examples that can be run and adapted independently.

## Choosing a method

The diagram below is a starting point for selecting among methods represented here. It is not a substitute for checking the assumptions of a test or understanding how the observations were collected.

![Illustrative guide to choosing a statistical method by outcome and study question](images/test-selection-guide.svg)

## Analyses and scripts

Run scripts from the repository root. Unless noted otherwise, data are defined inside each script and no external data file is required.

### Categorical data

| Script | Analysis | Example |
|---|---|---|
| [`chi_square_goodness_of_fit.R`](scripts/chi_square_goodness_of_fit.R) | Chi-square goodness-of-fit | Compares observed category counts with a specified probability distribution. |
| [`chi_square_goodness_of_fit_expected_counts.R`](scripts/chi_square_goodness_of_fit_expected_counts.R) | Chi-square goodness-of-fit | Uses supplied expected frequencies to define the expected distribution. |
| [`chi_square_goodness_of_fit_uniform_expected.R`](scripts/chi_square_goodness_of_fit_uniform_expected.R) | Chi-square goodness-of-fit | Compares observed counts with equal expected frequencies. |
| [`chi_square_test_of_independence.R`](scripts/chi_square_test_of_independence.R) | Chi-square test of independence | Evaluates association in a 4-by-2 contingency table. |
| [`proportion_test.R`](scripts/proportion_test.R) | One-proportion test | Uses `prop.test()` to compare a sample proportion with a hypothesized value. |

### Means, ranks, and group comparisons

| Script | Analysis | Example |
|---|---|---|
| [`z_test_known_sigma.R`](scripts/z_test_known_sigma.R) | One-sample z-test | Uses `BSDA::z.test()` with a specified population standard deviation. |
| [`t_test_unknown_sigma.R`](scripts/t_test_unknown_sigma.R) | One-sample t-test | Uses `t.test()` when the population standard deviation is not specified. |
| [`kruskal_wallis_five_groups.R`](scripts/kruskal_wallis_five_groups.R) | Kruskal-Wallis test | Compares five independent groups using ranked observations. |
| [`quiz_nonparametric_and_anova_three_drugs.R`](scripts/quiz_nonparametric_and_anova_three_drugs.R) | Multiple methods | Includes a three-group one-way ANOVA, a paired t-test, a sign test, and a chi-square independence example. |
| [`group_quiz_chi_square_wilcoxon_regression.R`](scripts/group_quiz_chi_square_wilcoxon_regression.R) | Multiple methods | Includes a chi-square independence test, a Wilcoxon rank-sum test, and a simple linear regression with a plot. |

### Bootstrap and resampling

| Script | Analysis | Example |
|---|---|---|
| [`bootstrap_confidence_interval.R`](scripts/bootstrap_confidence_interval.R) | Non-parametric bootstrap | Plots an ECDF and estimates a percentile confidence interval for the sample mean using 1,000 resamples. |

## Statistical workflow

For each analysis, start with the question and the data structure. Then check whether the test's assumptions fit the design, run the analysis, and interpret the estimate and uncertainty—not just whether a p-value crosses a threshold.

![Statistical hypothesis-testing workflow from research question to interpretation](images/hypothesis-testing-workflow.svg)

## Figures and example results

### Bootstrap example

The ECDF shows the distribution of the values used in the bootstrap script. An ECDF is a step function: at any value on the horizontal axis, it gives the proportion of observations at or below that value.

![Empirical cumulative distribution function for the bootstrap example data](images/empirical_cdf_bootstrap_data.png)

The bootstrap script resamples the observed values with replacement, recalculates the mean for each resample, and requests a percentile interval from the `boot` package.

![Illustration of bootstrap resampling and a percentile confidence interval](images/bootstrap-resampling.svg)

### Regression example

The following figure accompanies the simple linear regression example. It displays the relationship in the example data; it should not be read as evidence of a causal relationship.

![Scatter plot and fitted regression line for verbal reasoning and English scores](images/regression_verbal_vs_english.png)

## Repository layout

```text
.
├── data/
│   └── README.md
├── images/
│   ├── bootstrap-resampling.svg
│   ├── empirical_cdf_bootstrap_data.png
│   ├── hypothesis-testing-workflow.svg
│   ├── regression_verbal_vs_english.png
│   └── test-selection-guide.svg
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

## Requirements

- R 4.2 or newer is recommended.
- The scripts use R's built-in `stats` package, which is included with R.
- Additional packages used by the examples:
  - [`BSDA`](https://cran.r-project.org/package=BSDA) for z and sign tests.
  - [`boot`](https://cran.r-project.org/package=boot) for bootstrap resampling and confidence intervals.
  - [`reshape2`](https://cran.r-project.org/package=reshape2) to reshape the five-group data for the Kruskal-Wallis example.

Install any missing packages from an R session in the repository root:

```r
source("install_packages.R")
```

The installer checks for `BSDA`, `boot`, and `reshape2`, then installs packages that are not already available.

## Run the examples

1. Install [R](https://www.r-project.org/) if it is not already available.
2. Open a terminal or R session in the repository root.
3. Install the required packages with `source("install_packages.R")`.
4. Run an individual script, for example:

   ```r
   source("scripts/chi_square_goodness_of_fit.R")
   ```

5. Inspect the printed test output and any plot produced by the script. Repeat with another script to explore a different method.

Scripts are intended to be run independently. Some generate random observations with `rnorm()`; their exact output can vary from run to run because the scripts do not set a random seed. The bootstrap example also uses random resampling, so its interval may vary slightly between runs.

## Interpreting results responsibly

- Define the null and alternative hypotheses before running a test, and choose a significance level in advance when a decision threshold is needed.
- A small p-value is evidence against the null model under the test's assumptions; it is not the probability that the null hypothesis is true.
- Statistical significance does not measure practical importance. Consider effect sizes, confidence intervals, sample size, and the context of the question.
- A chi-square test of independence can provide evidence of association, but association by itself does not establish causation.
- A significant Kruskal-Wallis result indicates that not all group distributions are the same; it does not identify which groups differ. Follow-up comparisons require their own method and appropriate multiplicity handling.
- Rank-based methods are not automatically tests of medians. A median-focused interpretation requires additional assumptions about the shapes of the group distributions.
- The z-test assumes a known population standard deviation. The t-test estimates variability from the sample. Choose based on the problem and study design, not just convenience.
- The bootstrap interval is based on resampling the observed sample. Its usefulness depends on whether that sample reasonably represents the population of interest.

## Data and scope

The examples use small vectors and tables embedded in their scripts. The `data/` directory does not currently contain separate data files. The examples are intended to demonstrate R workflows and statistical interpretation; they are not a substitute for a full analysis plan or subject-matter review.

## Author

Created and maintained by **Stephen Austine**.

## License and reuse

Stephen Austine welcomes reuse, adaptation, and sharing of this code provided that you **star this repository** and **reference this repository** when reusing the work. Please include a link to this repository in any project or publication that incorporates these examples.

There is no separate `LICENSE` file in the repository at this time. The conditions above express the author's requested terms for reuse; check with the author if you need formal licensing terms for a particular use.
