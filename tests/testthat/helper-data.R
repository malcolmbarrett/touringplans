load_dataset <- function(name) {
  env <- new.env(parent = emptyenv())
  utils::data(list = name, package = "touringplans", envir = env)
  env[[name]]
}

dataset_names <- function() {
  items <- utils::data(package = "touringplans")$results[, "Item"]
  sort(sub(" .*$", "", items))
}

label_of <- function(x) {
  attr(x, "label", exact = TRUE)
}
