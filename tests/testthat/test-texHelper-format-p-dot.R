## ---- test-texHelper-format-p-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "relation and rounding"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FormatP(p = 0.0352),
          expected = "= .035"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatP(p = 1e-05),
          expected = "< .001"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatP(
            p = 0.0049,
            digits = 2
          ),
          expected = "< .01"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "missing"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FormatP(
            p = NA,
            missing = "= ??"
          ),
          expected = "= ??"
        )
      }
    )
  },
  text = "test-texHelper-format-p-dot"
)
