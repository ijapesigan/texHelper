## ---- test-texHelper-is-missing-value-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "one finite number"),
      code = {
        testthat::expect_false(object = texHelper:::.IsMissingValue(x = 0.5))
        testthat::expect_true(object = texHelper:::.IsMissingValue(x = NULL))
        testthat::expect_true(object = texHelper:::.IsMissingValue(x = NA))
        testthat::expect_true(object = texHelper:::.IsMissingValue(x = Inf))
        testthat::expect_true(object = texHelper:::.IsMissingValue(x = c(1, 2)))
        testthat::expect_true(object = texHelper:::.IsMissingValue(x = "a"))
      }
    )
  },
  text = "test-texHelper-is-missing-value-dot"
)
