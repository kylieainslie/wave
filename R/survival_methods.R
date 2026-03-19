#' Fit a time-varying vaccine effectiveness model
#'
#' @description
#' Fits a survival model with time-varying vaccine effectiveness using a
#' Cox proportional hazards framework with either step-function or
#' smooth-spline parameterisation of the VE trajectory.
#'
#' @param data A data frame in counting-process format (start, stop, event)
#'   or wide format that will be converted internally.
#' @param vacc_time Name of the column giving time of vaccination (NA for
#'   unvaccinated individuals).
#' @param event Name of the column giving the event indicator.
#' @param covariates Character vector of covariate column names to adjust for.
#' @param spline_df Integer. Degrees of freedom for spline smoothing of the
#'   VE trajectory. Ignored when `method = "step"`.
#' @param method One of `"step"` (piecewise-constant VE) or `"spline"`
#'   (penalised spline). Currently unimplemented.
#' @param ... Additional arguments passed to `survival::coxph()`.
#'
#' @return An object of class `wave_tv_ve` containing the fitted Cox model,
#'   estimated VE curve, and confidence intervals. Currently a placeholder.
#'
#' @export
#'
#' @examples
#' # TODO: add example once data utilities are implemented
fit_timevarying_ve <- function(data,
                               vacc_time,
                               event,
                               covariates = NULL,
                               spline_df  = 4,
                               method     = c("step", "spline"),
                               ...) {
  method <- match.arg(method)

  # TODO: convert data to counting-process format if needed
  # TODO: construct time-since-vaccination covariate
  # TODO: fit Cox model via survival::coxph()
  # TODO: extract and return VE(t) = 1 - exp(beta(t)) with CIs

  message("fit_timevarying_ve() is not yet implemented.")
  invisible(list(method = method))
}
