# Run by data-raw/build-data.R, which provides add_labels() and earlier objects.
library(tidyverse)
library(glue)

clean_data <- function(x) {
  d <- read_csv(
    glue("data-raw/{x}"),
    col_types = cols(
      date = col_date(format = "%m/%d/%Y"),
      datetime = col_datetime(format = ""),
      SACTMIN = col_double(),
      SPOSTMIN = col_double()
    )
  )
  d <- d %>%
    mutate(
      SACTMIN = ifelse(SACTMIN == -999, NA, SACTMIN),
      SPOSTMIN = ifelse(SPOSTMIN == -999, NA, SPOSTMIN)
    )
  names(d) <- c(
    "park_date",
    "wait_datetime",
    "wait_minutes_actual",
    "wait_minutes_posted"
  )
  assign(gsub(".csv", "", x), add_labels(d), envir = .GlobalEnv)
}

files <- list.files("data-raw", "*.csv")
attractions <- files[!grepl("entities|meta|variable-labels", files)]
walk(attractions, clean_data)

usethis::use_data(alien_saucers, overwrite = TRUE, version = 2)
usethis::use_data(dinosaur, overwrite = TRUE, version = 2)
usethis::use_data(expedition_everest, overwrite = TRUE, version = 2)
usethis::use_data(flight_of_passage, overwrite = TRUE, version = 2)
usethis::use_data(kilimanjaro_safaris, overwrite = TRUE, version = 2)
usethis::use_data(navi_river, overwrite = TRUE, version = 2)
usethis::use_data(pirates_of_caribbean, overwrite = TRUE, version = 2)
usethis::use_data(rock_n_rollercoaster, overwrite = TRUE, version = 2)
usethis::use_data(seven_dwarfs_train, overwrite = TRUE, version = 2)
usethis::use_data(slinky_dog, overwrite = TRUE, version = 2)
usethis::use_data(soarin, overwrite = TRUE, version = 2)
usethis::use_data(spaceship_earth, overwrite = TRUE, version = 2)
usethis::use_data(splash_mountain, overwrite = TRUE, version = 2)
usethis::use_data(toy_story_mania, overwrite = TRUE, version = 2)
