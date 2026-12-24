#' Variable labels
#'
#' @description
#' Each column in touringplans has a short, human-readable label stored in
#' its `label` attribute. For example, the label of
#' `touringplans_2018$park_close` is `"Close time"`. Labels add no class, so
#' each column keeps its type and class. Each dataset's help page lists its
#' labels under "Variable labels".
#'
#' @section Packages that use the labels:
#' ggplot2 (>= 4.0.0) uses a column's label as the default axis or legend
#' title when an aesthetic is mapped to the column by name, as in
#' `aes(x = park_temperature_high)` or `aes(x = .data$park_temperature_high)`.
#' For expressions such as `aes(x = factor(park_extra_magic_morning))`,
#' ggplot2 uses the expression itself as the title. gt (>= 0.9.0) uses the
#' labels as the default column labels in `gt::gt()`, and gtsummary uses them
#' as row labels.
#'
#' @section Reading, overriding, and removing labels:
#' Use `attr(x, "label")` to read one label or
#' `vapply(data, attr, character(1), which = "label")` to read all labels in a
#' dataset. If labelled is installed, `labelled::var_label()` also reads them.
#'
#' Titles set explicitly take precedence over the labels: use
#' `ggplot2::labs()` in a plot and `gt::cols_label()` in a table.
#'
#' Remove a label with `attr(x, "label") <- NULL`. To remove all column
#' labels from a data frame, use
#' `data[] <- lapply(data, function(x) { attr(x, "label") <- NULL; x })`.
#'
#' @section When labels are kept or dropped:
#' R operations can preserve or drop label attributes.
#'
#' * `dplyr::filter()`, `dplyr::slice()`, `dplyr::arrange()`,
#'   `dplyr::select()`, `dplyr::rename()`, and `dplyr::left_join()` keep the
#'   labels of every column except the `hms` time-of-day columns described
#'   below.
#' * Summary functions such as `mean()` drop labels, so a column computed in
#'   `dplyr::summarise()` usually has none; grouping columns keep theirs.
#'   Comparisons, `factor()`, and `as.numeric()` also drop labels.
#' * The time-of-day columns, which have class `hms` (`park_open`,
#'   `park_close`, and the opening, closing, parade, fireworks and show times
#'   in [parks_metadata_raw]), lose their labels when you subset rows,
#'   including when you use `dplyr::filter()`, `dplyr::slice()`, or joins.
#' * Arithmetic and `dplyr::lag()` keep the label, so a derived column can
#'   carry a label that no longer describes it. For example,
#'   `park_temperature_high / 150` still carries the label
#'   "Historic high temperature (F)". Update or remove a derived column's
#'   label before plotting or tabulating it.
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
#'   # An explicit title overrides the default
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
  labels <- lapply(data, attr, which = "label", exact = TRUE)
  unlabelled <- names(data)[vapply(labels, is.null, logical(1))]
  if (length(unlabelled) > 0) {
    stop(
      "No label for column(s): ",
      paste(unlabelled, collapse = ", "),
      call. = FALSE
    )
  }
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
