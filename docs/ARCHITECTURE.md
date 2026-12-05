# Architecture and reproduction guide

The original jointly authored academic work is preserved. The maintenance layer adds a dependency inventory and a path-adaptation helper without rewriting the research code.

## Components

| Layer | Location | Role |
|---|---|---|
| Data | `Projet/credit_customers.csv`, `Projet/Csv_nettoye_Mohamed/` | Historical data versions; not independent samples |
| Earlier experiments | `Projet/Projet_markdown.Rmd`, earlier credit-risk notebooks | Development history |
| Main analysis entry point | `Projet/Csv_nettoye_Mohamed/Projet_Credit_Risk_2.Rmd` | Latest dated notebook |
| Figures and supplementary material | `Projet/MachineLearning_Graphes2/`, `Projet/Rapport/` | Historical evaluation figures and LaTeX |
| Submitted work | `deliverables/` | Joint report and presentations |
| Maintenance | `requirements.R`, `scripts/prepare_analysis.R`, `docs/` | Reproduction support |

The latest notebook reads `base_credit_customers.csv` with semicolon separation. It includes feature recoding, scaling, conditional inference tree exploration, KNN, regularized logistic regression (caret glmnet), naive Bayes, LDA, QDA and SIRUS. K-fold and LOOCV sections are present.

## Quick start (from the repository root)

1. Install R, Pandoc and any required LaTeX tools.
2. Review the package inventory. Install missing packages explicitly in a separate R environment:

   ```sh
   Rscript -e "source('requirements.R'); install.packages(setdiff(packages, rownames(installed.packages())), repos='https://cloud.r-project.org')"
   ```

3. Generate a separate working notebook:

   ```sh
   Rscript scripts/prepare_analysis.R ../credit-risk-portable.Rmd
   ```

4. Review the generated file and render only in an isolated R session. The legacy notebook contains an explicit conditional SIRUS package installation, so inspect that section before running it.

The helper adapts the active macOS project path and the dataset path without changing model code. It does not execute or validate the notebook. The historical PDFs are not replaced.

## Audit findings

- Preprocessing is fitted on the full data before the train/test split (latest notebook, section A.5 then B.1). This can leak test-set information; future modelling should fit transformations within training folds only.
- B.1 labels the split 75/25 but the actual `sample.split(..., SplitRatio = 0.7)` uses 70/30. The implementation is the authoritative setting.
- Multiple sections resplit the data. A future benchmark should reuse a fixed stratified split and identical resampling folds for all models, with explicit seeds, metrics and class definitions.
- Review class imbalance, probability orientation and AUC calculation, and assess fairness before any real credit decision. The academic results are not a production scoring system.
- Verify data provenance and rights, and lock package versions only after a validated rerun.

The original notebooks and the published deliverables remain unchanged.
