## ---- test-texHelper-format-num-dot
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
          object = texHelper:::.FormatNum(x = 0.5),
          expected = ".50"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(x = 1.5),
          expected = "1.50"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(
            x = 0.5,
            nozero = FALSE
          ),
          expected = "0.50"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(
            x = 0.123456,
            digits = 3
          ),
          expected = ".123"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(x = 10),
          expected = "10.00"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "negative numbers keep the sign"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FormatNum(x = -0.5),
          expected = "-.50"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(
            x = -0.5,
            nozero = FALSE
          ),
          expected = "-0.50"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(x = -1.5),
          expected = "-1.50"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "vector"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FormatNum(x = c(0.5, -0.25)),
          expected = c(".50", "-.25")
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "separators, minus zero, and missing values"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FormatNum(
            x = 75404.2,
            digits = 0,
            big = "text"
          ),
          expected = "75,404"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(
            x = 1746.214,
            nozero = FALSE,
            big = "math"
          ),
          expected = "1{,}746.21"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(
            x = -0.0002,
            digits = 3
          ),
          expected = ".000"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(x = c(1, NA)),
          expected = c("1.00", "NA")
        )
        testthat::expect_identical(
          object = texHelper:::.FormatNum(
            x = NULL,
            missing = "??"
          ),
          expected = "??"
        )
      }
    )
  },
  text = "test-texHelper-format-num-dot"
)
