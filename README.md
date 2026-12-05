# Credit Risk Machine Learning

An academic machine learning project on credit risk classification, combining R-based data analysis, supervised learning, model evaluation and the communication of results through reports and presentations.

## Academic context

| Item | Details |
| --- | --- |
| Institution | Université Paris Nanterre |
| Programme | Master 1 — CMI Data Science for Social Sciences (D3S) |
| Course | Machine Learning |
| Academic year | 2024–2025, semester 1 |
| Authors | Charles Scannavino and Mohamed Traore |
| Main project deliverables | November 2024 |
| Languages and tools | R, R Markdown, LaTeX |

## Project objective

The project investigates the use of supervised classification methods for credit risk assessment. Its academic purpose is to examine how customer characteristics relate to the credit-risk target, explore classification approaches, and compare model behaviour using appropriate evaluation tools. It is not a production credit-scoring system or a lending recommendation tool.

## Data and analytical scope

The project archive contains `credit_customers.csv` and several associated CSV and spreadsheet versions used during the analysis. The original filenames and folder structure are retained for the R Markdown materials. The source inventory identifies plots relating to age, credit duration, employment, housing, job, savings, property, residence duration and other parties. The exact dataset provenance, record count, target encoding, preprocessing rules and differences between the data versions must be checked against the data and notebooks before reuse. Do not treat different versions as independent samples.

## Methodological scope

The available filenames and graphical outputs indicate the following topics. The precise implementation, final model list and experimental settings should be established from the original reports and notebooks.

| Topic | Evidence in the project archive |
| --- | --- |
| Exploratory analysis | Histograms, scatter plots, correlations and class-related graphics |
| K-nearest neighbours (KNN) | Dedicated KNN report materials, decision boundaries and optimal-k graphics |
| Logistic regression | Regression-related prediction and ROC graphics |
| Bayesian and discriminant classification | Bayes, NB/LDA/QDA-related figures |
| Tree-based classification | Tree and SIRUS-related graphics |
| Model selection and validation | Cross-validation and leave-one-out cross-validation (LOOCV) graphics |
| Performance assessment | Accuracy, confusion matrices and ROC graphics |

No numerical accuracy, AUC, ranking or claim of out-of-sample performance is asserted here without verification of the original results.

## Repository structure

```text
.
├── README.md
├── .gitignore
├── deliverables/
│   ├── report.pdf
│   ├── presentation.pdf
│   ├── presentation.odp
│   └── presentation_part1.pdf
└── Projet/
    ├── credit_customers.csv
    ├── Projet_markdown.Rmd
    ├── Projet_markdown.pdf
    ├── Csv_nettoye_Mohamed/
    │   ├── credit_customers.csv
    │   ├── base_credit_customers.csv
    │   ├── Ch_credit_customers.csv
    │   ├── Ch_credit_customers.xlsx
    │   ├── Credit_Risk.Rmd / .pdf
    │   ├── Projet_Credit_Risk.Rmd / .pdf
    │   ├── Projet_Credit_Risk_2.Rmd / .pdf
    │   └── Projet_Credit_Risk_Code_Momo.Rmd
    ├── MachineLearning_Graphes2/
    │   └── selected evaluation graphics
    └── Rapport/
        ├── Charles-KNN-TeX-Texte_et_Slides.pdf
        ├── Charles-KNN-TeX-Texte_et_Slides.tex
        ├── Charles-KNN-Slides.tex
        └── selected report graphics
```

The `deliverables/` directory contains the jointly authored report and presentation PDFs from the late-November submission, the editable second presentation, and the earlier presentation PDF. `Projet/Csv_nettoye_Mohamed/` preserves the notebook versions and associated datasets. `Projet_Credit_Risk_2.Rmd` is the latest dated credit-risk notebook identified in the inventory (28 November 2024); its PDF was generated earlier, so exact source-to-output correspondence has not been verified. Earlier notebooks are preserved for academic traceability, not represented as final results.

## Reproduction and usage

1. Clone the repository and consult `deliverables/report.pdf` and `deliverables/presentation.pdf` for the submitted work.
2. Install R and an R Markdown-capable environment, such as RStudio. Inspect the notebook setup chunks to identify and install the required packages; an exact package lockfile has not been established.
3. Open `Projet/Csv_nettoye_Mohamed/Projet_Credit_Risk_2.Rmd`. Review the original data paths, required encodings and data version. Adapt local absolute paths if present. Review any side effects before executing the code.
4. Run the analysis in an isolated R session, checking target encoding, feature transformations, training/test separation, resampling strategy and metric definitions. Render the R Markdown document after the required packages and data are available.
5. The supplementary LaTeX material is provided for archival purposes. Its original dependencies, image references and build environment may require adjustment.

No end-to-end rerun or dependency verification has been performed for this archival publication. The original code may contain environment-specific paths and draft sections. In particular, model comparison must be checked for leakage, class imbalance and consistent validation before interpreting reported performance.

## Publication scope and attribution

This repository is intended to preserve the authors' academic work. Course exercises, other students' presentations, textbook photocopies, unrelated `mtcars` examples, temporary R session files, duplicate ZIP archives and LaTeX build artifacts are excluded. Publication of jointly authored material and customer datasets requires the relevant permission and confirmation that no confidential or personal information is disclosed. Dataset rights are separate from rights in the authors' code and reports; no blanket open-source or data licence is asserted.

The README is based on the directory inventory supplied for the academic archive. Model results, source provenance and the final contents of individual documents remain to be verified against the files themselves.

## Architecture and portable reproduction

See the [architecture and reproduction guide](docs/ARCHITECTURE.md), the [R dependency inventory](requirements.R) and the [working-copy preparation script](scripts/prepare_analysis.R). These additions preserve the original coursework and do not certify a successful rerun.
