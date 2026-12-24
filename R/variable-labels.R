#' Variable labels
#'
#' @description
#' Every column of every dataset in touringplans carries a short,
#' human-readable label, stored as a plain `label` attribute on the column.
#' For example, the label of `touringplans_2018$park_close` is `"Close time"`.
#' The labels add no class, so the columns behave as they would without them.
#' The help page of each dataset lists its labels in a "Variable labels"
#' section.
#'
#' @section Packages that use the labels:
#' ggplot2 (>= 4.0.0) uses a column's label as the default axis or legend
#' title when an aesthetic is mapped to the column by name, as in
#' `aes(x = park_temperature_high)` or `aes(x = .data$park_temperature_high)`.
#' An expression such as `aes(x = factor(park_extra_magic_morning))` is
#' titled with the expression instead. gt (>= 0.9.0) uses the labels as the
#' default column labels in `gt::gt()`, and gtsummary uses them as row labels.
#'
#' @section Reading, overriding and removing labels:
#' Read a label with `attr(x, "label")`, or every label of a dataset with
#' `vapply(data, attr, character(1), which = "label")`.
#' `labelled::var_label()` reads them too, if that package is installed.
#'
#' Titles set explicitly take precedence over the labels: use
#' `ggplot2::labs()` in a plot and `gt::cols_label()` in a table.
#'
#' Remove a label with `attr(x, "label") <- NULL`. To remove the labels of
#' every column of a data frame, use
#' `data[] <- lapply(data, function(x) { attr(x, "label") <- NULL; x })`.
#'
#' @section When labels are kept or dropped:
#' Labels are attributes, so they follow R's usual rules for attributes:
#'
#' * `dplyr::filter()`, `dplyr::select()`, `dplyr::arrange()`,
#'   `dplyr::rename()` and `dplyr::left_join()` keep the labels of date,
#'   numeric and character columns.
#' * Summaries (the results of `dplyr::summarise()`), comparisons, `factor()`
#'   and `as.numeric()` drop them.
#' * The time-of-day columns, which have class `hms` (`park_open`,
#'   `park_close`, and the opening, closing, parade, fireworks and show times
#'   in [parks_metadata_raw]), lose their labels on any row subset, including
#'   `dplyr::filter()`, `dplyr::slice()` and joins.
#' * Arithmetic and `dplyr::lag()` keep the label, so a derived column can
#'   carry a label that no longer describes it. For example,
#'   `park_temperature_high / 150` still carries the label
#'   "Historic high temperature (F)". Relabel or remove the label of a derived
#'   column before you plot or tabulate it.
#'
#' @examples
#' # Read one label, then every label of a dataset
#' attr(seven_dwarfs_train_2018$park_temperature_high, "label")
#' vapply(seven_dwarfs_train_2018, attr, character(1), which = "label")
#'
#' # Remove one label, then every label
#' sdmt <- seven_dwarfs_train_2018
#' attr(sdmt$park_date, "label") <- NULL
#' sdmt[] <- lapply(sdmt, function(x) {
#'   attr(x, "label") <- NULL
#'   x
#' })
#'
#' # ggplot2 titles the axes and legend with the labels
#' if (
#'   requireNamespace("ggplot2", quietly = TRUE) &&
#'     utils::packageVersion("ggplot2") >= "4.0.0"
#' ) {
#'   p <- ggplot2::ggplot(
#'     seven_dwarfs_train_2018,
#'     ggplot2::aes(
#'       x = park_temperature_high,
#'       y = wait_minutes_posted_avg,
#'       colour = park_ticket_season
#'     )
#'   ) +
#'     ggplot2::geom_point(na.rm = TRUE)
#'   print(p)
#'
#'   # An explicit title wins
#'   p <- p + ggplot2::labs(x = "High temperature (F)")
#'   ggplot2::get_labs(p)$x
#' }
#'
#' # gt uses the labels as column labels; gt::cols_label() overrides them
#' if (
#'   requireNamespace("gt", quietly = TRUE) &&
#'     utils::packageVersion("gt") >= "0.9.0"
#' ) {
#'   columns <- c("park_date", "wait_minutes_posted_avg")
#'   waits <- head(seven_dwarfs_train_2018[columns])
#'   table <- gt::gt(waits)
#'   table <- gt::cols_label(table, park_date = "Park day")
#' }
#' @name variable_labels
NULL

# Build a markdown table of each column of `data` and its `label` attribute.
# Dataset help pages call it through inline R code at document time, so the
# documented labels always match the data. A column without a label is an
# error.
label_table <- function(data) {
  labels <- vapply(data, attr, character(1), which = "label", exact = TRUE)
  labels <- vapply(labels, escape_label, character(1))
  rows <- paste0("| `", names(data), "` | ", labels, " |")
  paste(c("| Column | Label |", "|:-------|:------|", rows), collapse = "\n")
}

# roxygen2 reads inline R output as markdown but keeps backslash sequences as
# Rd, so markdown's own backslash escapes do not work there. Markdown syntax
# characters become HTML entities, which markdown turns back into text, and
# Rd syntax characters get Rd escapes. roxygen2 escapes `%` itself.
label_escapes <- c(
  "&" = "&amp;",
  "\\" = "\\\\",
  "{" = "\\{",
  "}" = "\\}",
  "*" = "&#42;",
  "_" = "&#95;",
  "`" = "&#96;",
  "[" = "&#91;",
  "]" = "&#93;",
  "<" = "&#60;",
  ">" = "&#62;",
  "|" = "&#124;",
  "#" = "&#35;",
  "~" = "&#126;"
)

escape_label <- function(label) {
  chars <- strsplit(label, "", fixed = TRUE)[[1]]
  special <- chars %in% names(label_escapes)
  chars[special] <- label_escapes[chars[special]]
  paste(chars, collapse = "")
}
