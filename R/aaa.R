# jarl-ignore unused_function: unexported helper retained from an earlier version of the package
replace_null <- function(x) {
  x[sapply(x, is.null)] <- NA
  return(x)
}
