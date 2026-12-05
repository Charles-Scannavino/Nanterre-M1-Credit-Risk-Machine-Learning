# Prepare a working copy of the latest notebook without modifying the archive.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Usage from repository root: Rscript scripts/prepare_analysis.R <new-output.Rmd>")
root <- normalizePath(".", winslash = "/", mustWork = TRUE)
src <- file.path(root, "Projet", "Csv_nettoye_Mohamed", "Projet_Credit_Risk_2.Rmd")
if (!file.exists(src)) stop("Run from the repository root.")
out <- args[[1]]
if (file.exists(out) || dir.exists(out)) stop("Output already exists; choose a new path.")
if (!dir.exists(dirname(out))) stop("Output parent directory must exist.")
text <- readLines(src, encoding = "UTF-8", warn = FALSE)
project <- normalizePath(file.path(root, "Projet"), winslash = "/", mustWork = TRUE)
data <- normalizePath(file.path(project, "Csv_nettoye_Mohamed", "base_credit_customers.csv"),
                      winslash = "/", mustWork = TRUE)
old_root <- '"/Users/charles/Desktop/Nanterre/2024-2025/s1/Machine_Learning/Projet"'
old_data <- '"Csv_nettoye_Mohamed/base_credit_customers.csv"'
if (!any(grepl(old_root, text, fixed = TRUE)) ||
    !any(grepl(old_data, text, fixed = TRUE))) stop("Expected historical paths not found.")
text <- gsub(old_root, encodeString(project, quote = '"'), text, fixed = TRUE)
text <- gsub(old_data, encodeString(data, quote = '"'), text, fixed = TRUE)
con <- file(out, open = "wx", encoding = "UTF-8")
tryCatch(writeLines(text, con), finally = close(con))
cat("Prepared working copy:", normalizePath(out, winslash = "/"), "\n")
cat("Review the notebook and install dependencies before rendering. Model logic is unchanged.\n")
