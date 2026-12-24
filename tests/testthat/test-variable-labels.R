test_that("label_table() has a row for every column of every dataset", {
  for (name in dataset_names()) {
    data <- load_dataset(name)
    table <- strsplit(label_table(data), "\n", fixed = TRUE)[[1]]
    rows <- table[-(1:2)]
    expect_length(rows, ncol(data))
    expect_identical(
      rows,
      paste0("| `", names(data), "` | ", vapply(data, label_of, ""), " |"),
      info = name
    )
  }
})

test_that("label_table() escapes markdown and Rd syntax in labels", {
  data <- data.frame(x = 1)
  attr(data$x, "label") <- "Share of *all* | {100%} & a\\b"
  expect_identical(
    label_table(data),
    paste(
      "| Column | Label |",
      "|:-------|:------|",
      "| `x` | Share of &#42;all&#42; &#124; \\{100%\\} &amp; a\\\\b |",
      sep = "\n"
    )
  )
})

test_that("label_table() errors on a column without a label", {
  data <- data.frame(labelled_col = 1, no_label_a = 2, no_label_b = 3)
  attr(data$labelled_col, "label") <- "Labelled"
  expect_error(
    label_table(data),
    "No label for column(s): no_label_a, no_label_b",
    fixed = TRUE
  )
})
