## ---- test-texHelper-gif-write-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::skip_if_not_installed(pkg = "ggplot2")
    testthat::skip_if_not_installed(pkg = "magick")

    testthat::test_that(
      desc = paste(text, "writes a GIF, frames, and a PDF"),
      code = {
        root <- tempfile(pattern = "gif")
        on.exit(expr = unlink(x = root, recursive = TRUE))
        fig <- function(frame,
                        size) {
          ggplot2::ggplot(
            data = data.frame(x = 1:3, y = frame * 1:3),
            mapping = ggplot2::aes(x = x, y = y)
          ) +
            ggplot2::geom_point()
        }
        gif <- texHelper:::.GifWrite(
          fig = fig,
          frames = 1:2,
          name = "demo",
          fps = 2,
          path = root
        )
        testthat::expect_true(
          object = file.exists(gif)
        )
        testthat::expect_error(
          object = texHelper:::.GifWrite(
            fig = fig,
            frames = 1:2,
            name = "demo",
            fps = 3,
            path = root
          )
        )
      }
    )
  },
  text = "test-texHelper-gif-write-dot"
)
