## ---- test-texHelper-stars-pad-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "padding to three"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.StarsPad(p = 0.2),
          expected = "\\phantom{^{\\ast\\ast\\ast}}"
        )
        testthat::expect_identical(
          object = texHelper:::.StarsPad(p = 0.03),
          expected = "^{\\ast\\phantom{\\ast\\ast}}"
        )
        testthat::expect_identical(
          object = texHelper:::.StarsPad(p = 0.005),
          expected = "^{\\ast\\ast\\phantom{\\ast}}"
        )
        testthat::expect_identical(
          object = texHelper:::.StarsPad(p = 1e-04),
          expected = "^{\\ast\\ast\\ast}"
        )
      }
    )
  },
  text = "test-texHelper-stars-pad-dot"
)
