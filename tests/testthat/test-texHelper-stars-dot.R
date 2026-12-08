## ---- test-texHelper-stars-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "thresholds"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.Stars(p = 0.2),
          expected = ""
        )
        testthat::expect_identical(
          object = texHelper:::.Stars(p = 0.03),
          expected = "^{\\ast}"
        )
        testthat::expect_identical(
          object = texHelper:::.Stars(p = 0.005),
          expected = "^{\\ast\\ast}"
        )
        testthat::expect_identical(
          object = texHelper:::.Stars(p = 1e-04),
          expected = "^{\\ast\\ast\\ast}"
        )
        testthat::expect_identical(
          object = texHelper:::.Stars(p = NA),
          expected = ""
        )
      }
    )
  },
  text = "test-texHelper-stars-dot"
)
