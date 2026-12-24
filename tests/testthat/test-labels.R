test_that("the package exports all 19 datasets", {
  expect_length(dataset_names(), 19)
})

test_that("every column of every dataset has a single non-empty label", {
  unlabelled <- character()
  for (name in dataset_names()) {
    data <- load_dataset(name)
    for (column in names(data)) {
      label <- label_of(data[[column]])
      ok <- is.character(label) &&
        length(label) == 1 &&
        !is.na(label) &&
        nzchar(label)
      if (!ok) {
        unlabelled <- c(unlabelled, paste0(name, "$", column))
      }
    }
  }
  expect_identical(unlabelled, character())
})

test_that("labels do not add a class to any column", {
  for (name in dataset_names()) {
    data <- load_dataset(name)
    classes <- unique(unlist(lapply(data, class)))
    expect_false(any(c("labelled", "haven_labelled") %in% classes), info = name)
  }
})

test_that("analysis datasets carry the expected labels", {
  expected <- c(
    park_date = "Date",
    wait_hour = "Hour of day",
    attraction_name = "Attraction",
    attraction_short_name = "Attraction (short name)",
    attraction_park = "Park",
    attraction_land = "Land",
    attraction_duration = "Ride duration (minutes)",
    attraction_wait_per_hundred_average = "Average wait per 100 guests (minutes)",
    wait_minutes_actual_avg = "Average actual wait (minutes)",
    wait_minutes_posted_avg = "Average posted wait (minutes)",
    park_open = "Open time",
    park_close = "Close time",
    park_extra_magic_morning = "Extra Magic Morning",
    park_extra_magic_evening = "Extra Magic Evening",
    park_ticket_season = "Ticket season",
    park_temperature_average = "Historic average temperature (F)",
    park_temperature_high = "Historic high temperature (F)"
  )
  labels_or_na <- function(data) {
    vapply(
      data,
      function(x) {
        label <- label_of(x)
        if (is.null(label)) NA_character_ else label
      },
      character(1)
    )
  }

  touringplans <- load_dataset("touringplans_2018")
  expect_setequal(names(touringplans), names(expected))
  expect_identical(
    labels_or_na(touringplans),
    expected[names(touringplans)]
  )

  seven_dwarfs <- load_dataset("seven_dwarfs_train_2018")
  expect_identical(
    labels_or_na(seven_dwarfs),
    expected[names(seven_dwarfs)]
  )
})

test_that("wait time datasets carry the expected labels", {
  expected <- list(
    park_date = "Date",
    wait_datetime = "Date and time of wait",
    wait_minutes_actual = "Actual wait (minutes)",
    wait_minutes_posted = "Posted wait (minutes)"
  )
  data <- load_dataset("seven_dwarfs_train")
  expect_identical(lapply(data, label_of), expected)
})

test_that("park metadata carries the expected labels", {
  data <- load_dataset("parks_metadata_raw")
  expect_identical(
    label_of(data$wdw_ticket_season),
    "Ticket season"
  )
  expect_identical(
    label_of(data$wdwmaxtemp),
    "Historic high temperature (F)"
  )
  expect_identical(
    label_of(data$mkemhmorn),
    "Magic Kingdom Extra Magic Morning"
  )
  expect_identical(
    label_of(data$mkclose),
    "Magic Kingdom close time"
  )
})

test_that("ggplot2 uses labels as default axis and legend titles", {
  skip_if_not_installed("ggplot2", "4.0.0")
  data <- load_dataset("seven_dwarfs_train_2018")

  p <- ggplot2::ggplot(
    data,
    ggplot2::aes(
      x = park_temperature_high,
      y = wait_minutes_posted_avg,
      colour = park_ticket_season
    )
  ) +
    ggplot2::geom_point()
  labs <- ggplot2::get_labs(p)
  expect_identical(labs$x, "Historic high temperature (F)")
  expect_identical(labs$y, "Average posted wait (minutes)")
  expect_identical(labs$colour, "Ticket season")

  explicit <- ggplot2::get_labs(p + ggplot2::labs(x = "Temperature"))
  expect_identical(explicit$x, "Temperature")
  expect_identical(explicit$y, "Average posted wait (minutes)")

  as_factor <- ggplot2::ggplot(
    data,
    ggplot2::aes(x = factor(park_extra_magic_morning))
  ) +
    ggplot2::geom_bar()
  expect_identical(
    ggplot2::get_labs(as_factor)$x,
    "factor(park_extra_magic_morning)"
  )
})

test_that("gt uses labels as default column labels", {
  skip_if_not_installed("gt", "0.9.0")
  data <- load_dataset("seven_dwarfs_train_2018")
  data <- data[1:3, c("park_date", "wait_minutes_posted_avg")]

  html <- gt::as_raw_html(gt::gt(data), inline_css = FALSE)
  expect_match(html, ">Date<", fixed = TRUE)
  expect_match(html, ">Average posted wait (minutes)<", fixed = TRUE)
  expect_no_match(html, ">wait_minutes_posted_avg<", fixed = TRUE)
})

test_that("common dplyr verbs keep labels on double, Date and character columns", {
  skip_if_not_installed("dplyr")
  data <- load_dataset("seven_dwarfs_train_2018")
  columns <- c("wait_minutes_posted_avg", "park_date", "park_ticket_season")
  expected <- list(
    "Average posted wait (minutes)",
    "Date",
    "Ticket season"
  )
  labels_of <- function(x, cols = columns) {
    unname(lapply(x[cols], label_of))
  }

  filtered <- dplyr::filter(data, wait_hour == 10)
  expect_identical(labels_of(filtered), expected)

  selected <- dplyr::select(data, dplyr::all_of(columns))
  expect_identical(labels_of(selected), expected)

  arranged <- dplyr::arrange(data, wait_minutes_posted_avg)
  expect_identical(labels_of(arranged), expected)

  renamed <- dplyr::rename(data, posted = wait_minutes_posted_avg)
  expect_identical(
    labels_of(renamed, c("posted", "park_date", "park_ticket_season")),
    expected
  )

  lookup <- dplyr::tibble(
    park_date = unique(data$park_date),
    flag = TRUE
  )
  joined <- dplyr::left_join(data, lookup, by = "park_date")
  expect_identical(labels_of(joined), expected)
})

test_that("summaries and type conversions drop labels", {
  skip_if_not_installed("dplyr")
  data <- load_dataset("seven_dwarfs_train_2018")
  expect_type(label_of(data$wait_minutes_posted_avg), "character")
  expect_type(label_of(data$park_temperature_high), "character")
  expect_type(label_of(data$park_extra_magic_morning), "character")

  summarised <- dplyr::summarise(
    data,
    posted = mean(wait_minutes_posted_avg, na.rm = TRUE)
  )
  expect_null(label_of(summarised$posted))

  expect_null(label_of(as.numeric(data$park_temperature_high)))
  expect_null(label_of(factor(data$park_extra_magic_morning)))
})

test_that("row subsetting drops the label on hms columns", {
  skip_if_not_installed("dplyr")
  data <- load_dataset("seven_dwarfs_train_2018")
  expect_identical(label_of(data$park_close), "Close time")

  filtered <- dplyr::filter(data, wait_hour == 10)
  expect_null(label_of(filtered$park_close))
})
