## ---- test-texHelper-fig-save-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::skip_if_not_installed(pkg = "ggplot2")

    testthat::test_that(
      desc = paste(text, "writes a PDF and a PNG"),
      code = {
        root <- tempfile(pattern = "fig")
        on.exit(expr = unlink(x = root, recursive = TRUE))
        plot <- ggplot2::ggplot(
          data = data.frame(x = 1:3, y = 1:3),
          mapping = ggplot2::aes(x = x, y = y)
        ) +
          ggplot2::geom_point()
        files <- texHelper:::.FigSave(
          plot = plot,
          name = "demo",
          size = "column",
          path = root
        )
        testthat::expect_named(
          object = files,
          expected = c("pdf", "png")
        )
        testthat::expect_true(
          object = all(file.exists(files))
        )
      }
    )
  },
  text = "test-texHelper-fig-save-dot"
)
