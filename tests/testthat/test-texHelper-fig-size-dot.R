## ---- test-texHelper-fig-size-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "presets and height override"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.FigSize(size = "column")$width,
          expected = 3.3
        )
        testthat::expect_identical(
          object = texHelper:::.FigSize(size = "slide")$family,
          expected = "sans"
        )
        testthat::expect_identical(
          object = texHelper:::.FigSize(
            size = "page",
            height = 5
          )$height,
          expected = 5
        )
        testthat::expect_error(
          object = texHelper:::.FigSize(size = "poster")
        )
      }
    )
  },
  text = "test-texHelper-fig-size-dot"
)
