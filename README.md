# Clinical Data Science in R

<p align="center">
  <a href="https://cttir.github.io/clinical-data-science-in-r/"><img src="images/cover.png" alt="Clinical Data Science in R cover" width="184"></a>
</p>

*Methods in Clinical AI and Translational Trauma Research*

[Read online](https://cttir.github.io/clinical-data-science-in-r/) · [PDF](https://cttir.github.io/clinical-data-science-in-r/clinical-data-science-in-r.pdf) · [EPUB](https://cttir.github.io/clinical-data-science-in-r/clinical-data-science-in-r.epub) · [All CTTIR books](https://cttir.github.io/website/books/) · [Public data in R](public-data/)

The 28 chapters follow a clinical question through model development and evaluation, ethics, regulation and data protection. Every computational chapter contains a complete R lab with
synthetic data and verified target values.

Companion course (eight workshops, 32 teaching units): <https://cttir.github.io/clinical-data-science-in-r-course/>

Sister course on the ethics of technology, data and AI in medicine, *Data, Algorithms, Responsibility*:
<https://cttir.github.io/data-algorithms-responsibility/>

## Structure

| Part | Chapters |
|---|---|
| I · The question before the model | B01–B04 |
| II · How models learn and how evidence arises | B05–B08 |
| III · Diagnostics and measurement in four case studies | B09–B12 |
| IV · Complex models for trauma research | B13–B16 |
| V · Care systems and translation into practice | B17–B20 |
| VI · Ethics, law and the protection of data and systems | B21–B24 |
| VII · Special topics and project workshop | B25–B28 |

The chapter number is the fixed identifier (chapter 9 = B09) used by the course and by teaching teams. The chapter
register is in [`editorial/chapter-register.csv`](editorial/chapter-register.csv).

Companion books: [Methods in R](https://cttir.github.io/methods-in-r/) ·
[Scientometrics in R](https://cttir.github.io/scientometrics-in-r/) ·
[Strategy in R](https://cttir.github.io/strategy-in-r/). Further courses:
[CTTIR Courses](https://cttir.github.io/courses/) · [CTTIR Tutorials](https://cttir.github.io/tutorials/).

## Building locally

The project was created with [bookgen](https://github.com/r-heller/bookgen) and keeps its structure
(`_quarto.yml`, `index.qmd`, `chapters/`, `appendices/`, `references.bib`).

Install Python 3 with `pypdf` for PDF validation, and a TeX distribution for PDF output.

Requirements: [Quarto](https://quarto.org/) ≥ 1.10.19 and R ≥ 4.5 with ggplot2, dplyr, tidyr, lme4, deSolve,
glmnet, pROC, dagitty, class, cluster, mclust, simmer, forecast, xgboost, fpc, patchwork, digest and knitr/rmarkdown (exact versions in the
appendix “Edition notes”).

```sh
python3 scripts/update-page-provenance.py
quarto render          # HTML, PDF and EPUB into _book/
python3 scripts/finalize-book.py _book
python3 scripts/check-book.py _book
quarto preview
```

R results are stored with `freeze: auto` in `_freeze/`, which is committed; the GitHub Actions build therefore does
not re-run chapter code. R with knitr and rmarkdown is still installed for EPUB assembly.
After changing a chapter, render it locally and commit the updated `_freeze/`.

Pull requests run the same format, provenance and download checks with read-only repository
permissions. Only successful main-branch builds can deploy to GitHub Pages. These publication
checks do not replace fresh execution of the scientific labs.

## Data

All examples use synthetic data generated in the chapter with a fixed seed, or explicitly cited published figures.
The repository contains no patient data and no unpublished project results.

## Citation

> Heller, R. (2026). *Clinical Data Science in R: Methods in Clinical AI and Translational Trauma
> Research.* <https://cttir.github.io/clinical-data-science-in-r/>

## Use of LLM tools

Where applicable, LLM tools were used for narrowly defined, non-authorial tasks: copyediting, prose refinement,
Markdown/LaTeX formatting, boilerplate scaffolding (such as CI configurations and build scripts), and code
refactoring. Tools included [Chat AI](https://kisski.gwdg.de/leistungen/2-02-llm-service/), the KISSKI (GWDG)
service, and self-hosted models served through a local vLLM architecture on an Ubuntu Linux workstation with Intel
processors and NVIDIA GPUs. Self-hosted use also includes models that were further trained (fine-tuned) or
weight-edited in-house for specific tasks. All self-hosted models ran locally, with no data sent to third parties.

All scientific claims, methodological choices, analyses, interpretations and conclusions are the author's own. All
content and references were revised and verified by the author; every reference was checked against its DOI,
ISBN or official source.

## Licence

Text and figures: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (see
[`LICENSE-CONTENT.md`](LICENSE-CONTENT.md)). Code: MIT (see [`LICENSE`](LICENSE)).

A separate **Fresh chapter labs** workflow removes the committed result cache in
its disposable checkout and executes all 28 numbered chapters on R 4.5.0 and
4.6.1. It records source/result hashes, package versions and logs without
committing regenerated outputs. Deliberately unevaluated conceptual examples
remain unevaluated; passing teaching targets is not clinical validation.
