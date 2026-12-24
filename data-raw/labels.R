# Column labels for every dataset in the package.
#
# data-raw/variable-labels.csv is the single source of truth: one row per
# column name, with a short, plot-ready label. add_labels() stores each label
# as a plain `label` attribute on the column vector, which ggplot2 (>= 4.0.0)
# and gt (>= 0.9.0) use as the default axis, legend and column titles.

variable_labels <- utils::read.csv(
  "data-raw/variable-labels.csv",
  colClasses = "character",
  na.strings = character(),
  encoding = "UTF-8"
)

local({
  duplicated_variables <- unique(
    variable_labels$variable[duplicated(variable_labels$variable)]
  )
  if (length(duplicated_variables) > 0) {
    stop(
      "Duplicated variables in variable-labels.csv: ",
      paste(duplicated_variables, collapse = ", "),
      call. = FALSE
    )
  }
  empty <- variable_labels$variable[!nzchar(trimws(variable_labels$label))]
  if (length(empty) > 0) {
    stop(
      "Empty labels in variable-labels.csv: ",
      paste(empty, collapse = ", "),
      call. = FALSE
    )
  }
})

labelled_columns <- new.env(parent = emptyenv())
labelled_columns$names <- character()

# Set the label of every column of `data` from the table, replacing any label
# a column picked up from an earlier step (for example, through a join).
add_labels <- function(data, labels = variable_labels) {
  unlabelled <- setdiff(names(data), labels$variable)
  if (length(unlabelled) > 0) {
    stop(
      "No label in variable-labels.csv for: ",
      paste(unlabelled, collapse = ", "),
      call. = FALSE
    )
  }

  # Modify the underlying list so that data frame attributes, such as the
  # `spec` of a readr table, are left untouched.
  data_class <- class(data)
  data <- unclass(data)
  for (column in names(data)) {
    attr(data[[column]], "label") <- labels$label[labels$variable == column]
  }
  class(data) <- data_class

  labelled_columns$names <- union(labelled_columns$names, names(data))
  data
}

# Error if the table holds a label for a column that no dataset has.
check_labels_used <- function(labels = variable_labels) {
  unused <- setdiff(labels$variable, labelled_columns$names)
  if (length(unused) > 0) {
    stop(
      "Labels in variable-labels.csv for columns no dataset has: ",
      paste(unused, collapse = ", "),
      call. = FALSE
    )
  }
  invisible(TRUE)
}
