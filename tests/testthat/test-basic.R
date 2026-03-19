test_that("estimate_waning() exists and returns invisibly", {
  result <- estimate_waning(
    data        = data.frame(),
    method      = "cox",
    time_var    = "t",
    outcome_var = "event",
    vacc_var    = "vaccinated"
  )
  expect_type(result, "list")
  expect_equal(result$method, "cox")
})

test_that("simulate_waning() exists and returns a data frame", {
  result <- simulate_waning(n = 10, seed = 1)
  expect_s3_class(result, "data.frame")
})

test_that("fit_timevarying_ve() exists and returns invisibly", {
  result <- fit_timevarying_ve(
    data      = data.frame(),
    vacc_time = "vacc_time",
    event     = "event",
    method    = "step"
  )
  expect_type(result, "list")
  expect_equal(result$method, "step")
})
