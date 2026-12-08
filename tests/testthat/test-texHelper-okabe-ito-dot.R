## ---- test-texHelper-okabe-ito-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "eight colours without black"),
      code = {
        out <- texHelper:::.OkabeIto()
        testthat::expect_type(
          object = out,
          type = "character"
        )
        testthat::expect_length(
          object = out,
          n = 8L
        )
        testthat::expect_false(
          object = "#000000" %in% out
        )
      }
    )
  },
  text = "test-texHelper-okabe-ito-dot"
)
