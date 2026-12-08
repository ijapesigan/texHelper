## ---- test-texHelper-fig-theme-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::skip_if_not_installed(pkg = "ggplot2")

    testthat::test_that(
      desc = paste(text, "returns a ggplot2 theme"),
      code = {
        testthat::expect_s3_class(
          object = texHelper:::.FigTheme(size = "slide"),
          class = "theme"
        )
      }
    )
  },
  text = "test-texHelper-fig-theme-dot"
)
