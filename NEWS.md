# touringplans 0.0.1.9000

* Each dataset now includes short column labels stored as `label` attributes.
  ggplot2 (>= 4.0.0) uses them as default axis and legend titles, gt
  (>= 0.9.0) as column labels, and gtsummary as row labels. Each dataset's
  help page lists its labels. See `?variable_labels` for instructions on
  reading, overriding, and removing them.
