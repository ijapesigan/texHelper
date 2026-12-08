## ---- test-texHelper-format-ci-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "limits"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FormatCi(
            lower = -0.0661,
            upper = -0.0023,
            digits = 3
          ),
          expected = "[-.066, -.002]"
        )
        testthat::expect_identical(
          object = texHelper:::.FormatCi(
            lower = 1.03,
            upper = 1.16,
            nozero = FALSE
          ),
          expected = "[1.03, 1.16]"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "missing limit"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FormatCi(
            lower = NA,
            upper = 0.5,
            missing = "??"
          ),
          expected = "[??, .50]"
        )
      }
    )
  },
  text = "test-texHelper-format-ci-dot"
)
