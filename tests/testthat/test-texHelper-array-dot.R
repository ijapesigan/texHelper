## ---- test-texHelper-array-dot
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
          object = texHelper:::.Array(
            x = matrix(data = 1.5)
          ),
          expected = "\\begin{array}{c}\n1.50 \\\\\n\\end{array}"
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
          object = texHelper:::.Array(
            x = x,
            digits = 1
          ),
          expected = paste0(
            "\\begin{array}{cc}\n",
            "1.0 & 3.0 \\\\2.0 & 4.0 \\\\\n",
            "\\end{array}"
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
          object = texHelper:::.Array(x = x),
          expected = "\\begin{array}{cc}\nx & 1.50 \\\\\n\\end{array}"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "errors"),
      code = {
        testthat::expect_error(
          object = texHelper:::.Array(x = 1:3)
        )
      }
    )
  },
  text = "test-texHelper-array-dot"
)
