# touringplans (development version)

* Every column of every dataset now carries a short `label` attribute, which
  ggplot2 (>= 4.0.0) uses as the default axis and legend title and gt
  (>= 0.9.0) uses as the default column label; gtsummary reads it too. The help
  page of each dataset lists its labels, and `?variable_labels` explains how to
  read, override and remove them.
