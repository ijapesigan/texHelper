## ---- test-texHelper-round-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "known values"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.Round(
            x = 1.234,
            digits = 2
          ),
          expected = "1.23"
        )
        testthat::expect_identical(
          object = texHelper:::.Round(
            x = 3,
            digits = 2
          ),
          expected = "3.00"
        )
        testthat::expect_identical(
          object = texHelper:::.Round(
            x = 3.14159,
            digits = 0
          ),
          expected = "3"
        )
        testthat::expect_identical(
          object = texHelper:::.Round(x = -1.5),
          expected = "-1.50"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "vector"),
      code = {
        out <- texHelper:::.Round(
          x = c(1.234, 10),
          digits = 2
        )
        testthat::expect_length(
          object = out,
          n = 2
        )
        testthat::expect_identical(
          object = trimws(x = out),
          expected = c("1.23", "10.00")
        )
      }
    )
  },
  text = "test-texHelper-round-dot"
)
