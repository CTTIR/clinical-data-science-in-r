# Who contributes to the final column?

[Read Clinical Data Science in R](https://cttir.github.io/clinical-data-science-in-r/) · [R script](analysis.R) · [Results](results.csv)

The meaning of the final column changes with the study. For the lung data, a row enters our descriptive table if time, status and ECOG score are available. For pbc the analysis here covers the randomised subset with a recorded bilirubin value. For Orthodont the two visits at ages 8 and 14 must come from the same child.

![Who contributes to the final column?](comparison.png)

| Study | Rows | Participants | Included | Excluded |
| --- | --- | --- | --- | --- |
| lung | 228 | 228 | 227 | 1 |
| pbc | 418 | 418 | 312 | 106 |
| Orthodont | 108 | 27 | 27 | 0 |

Read each pair of bars from left to right. In pbc the restriction to assigned treatment removes participants by design. Calling every excluded record a missing measurement would misstate how that cohort was assembled. In Orthodont the denominator is the number of children even though the file contains four rows per child. The script retains the original event codes. An event comparison would require its own definition of the outcome, censoring and time origin.

## Repeat the calculation

Open the public-data directory of a [local copy](https://github.com/CTTIR/clinical-data-science-in-r/archive/refs/heads/main.zip) of this book in R. Install the recommended R packages survival and nlme if needed. The script writes the figure and the unrounded results in the working directory. Keep a copy of the session information when comparing versions.

```r
source("analysis.R")
sessionInfo()
```

## Data and methods

- [lung](https://stat.ethz.ch/R-manual/R-devel/library/survival/html/lung.html) · Loprinzi et al. (1994), Journal of Clinical Oncology 12, 601–607.
- [pbc](https://stat.ethz.ch/R-manual/R-devel/library/survival/html/pbc.html) · Therneau and Grambsch (2000), Modeling Survival Data.
- [Orthodont](https://stat.ethz.ch/R-manual/R-devel/library/nlme/html/Orthodont.html) · Potthoff and Roy (1964), Biometrika 51, 313–326.
- Therneau and colleagues, [survival](https://CRAN.R-project.org/package=survival). Pinheiro, Bates and colleagues, [nlme](https://CRAN.R-project.org/package=nlme).
- [R Core Team](https://www.R-project.org/). R 4.6.2. See also the references in the linked data documentation.
