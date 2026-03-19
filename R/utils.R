# Internal utility functions for wave.
# Not exported.

#' Check that required columns are present in a data frame
#'
#' @param data A data frame.
#' @param cols Character vector of required column names.
#' @param call The calling environment for error messages (unused placeholder).
#'
#' @return Invisibly returns `data`. Stops with an informative error if any
#'   column is missing.
#'
#' @keywords internal
check_cols <- function(data, cols, call = NULL) {
  missing <- setdiff(cols, names(data))
  if (length(missing) > 0) {
    stop(
      "Required column(s) not found in `data`: ",
      paste(missing, collapse = ", "),
      call. = FALSE
    )
  }
  invisible(data)
}

#' Convert VE to hazard ratio
#'
#' @param ve Numeric vector of vaccine effectiveness values in (0, 1).
#'
#' @return Numeric vector of corresponding hazard ratios (1 - ve).
#'
#' @keywords internal
ve_to_hr <- function(ve) {
  # TODO: add input validation
  1 - ve
}

#' Convert hazard ratio to VE
#'
#' @param hr Numeric vector of hazard ratios.
#'
#' @return Numeric vector of corresponding vaccine effectiveness values.
#'
#' @keywords internal
hr_to_ve <- function(hr) {
  1 - hr
}
