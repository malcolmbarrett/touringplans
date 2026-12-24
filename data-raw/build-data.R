# Rebuild every dataset in data/ from the raw CSVs in data-raw/.
#
# Run from the package root in a fresh R session:
#
#   Rscript data-raw/build-data.R
#
# The scripts run in dependency order: touringplans_2018.R uses the wait time
# datasets, `attraction_datasets` and `parks_metadata_raw` built before it.

source("data-raw/labels.R")
source("data-raw/wait-time-data.R")
source("data-raw/attractions.R")
source("data-raw/touringplans_metadata.R")
source("data-raw/touringplans_2018.R")
check_labels_used()
