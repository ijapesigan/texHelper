## ---- test-texHelper-tabular-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "known values k = 1"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.Tabular(
            x = matrix(data = 1.5),
            digits = 1
          ),
          expected = "$1.5$ \\\\"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "known values k = 2"),
      code = {
        x <- matrix(
          data = c(1, 2, 3, 4),
          nrow = 2
        )
        testthat::expect_identical(
          object = texHelper:::.Tabular(
            x = x,
            digits = 1
          ),
          expected = "$1.0$ & $3.0$ \\\\$2.0$ & $4.0$ \\\\"
        )
        testthat::expect_identical(
          object = texHelper:::.Tabular(
            x = x,
            digits = 1,
            open = "",
            close = ""
          ),
          expected = "1.0 & 3.0 \\\\2.0 & 4.0 \\\\"
        )
        testthat::expect_true(
          object = grepl(
            pattern = "a  &  $1.0$ & $3.0$",
            x = texHelper:::.Tabular(
              x = x,
              digits = 1,
              init = "a"
            ),
            fixed = TRUE
          )
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "data frame with text"),
      code = {
        x <- data.frame(
          a = "x",
          b = 1.5
        )
        testthat::expect_identical(
          object = texHelper:::.Tabular(x = x),
          expected = "x & $1.50$ \\\\"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "errors"),
      code = {
        testthat::expect_error(
          object = texHelper:::.Tabular(x = 1:3)
        )
      }
    )
  },
  text = "test-texHelper-tabular-dot"
)
