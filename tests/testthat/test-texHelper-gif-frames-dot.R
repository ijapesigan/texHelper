## ---- test-texHelper-gif-frames-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::skip_if_not_installed(pkg = "ggplot2")
    testthat::skip_if_not_installed(pkg = "magick")

    testthat::test_that(
      desc = paste(text, "splits a GIF into frames"),
      code = {
        root <- tempfile(pattern = "frames")
        on.exit(expr = unlink(x = root, recursive = TRUE))
        testthat::expect_identical(
          object = texHelper:::.GifFrames(path = root),
          expected = integer(length = 0L)
        )
        fig <- function(frame,
                        size) {
          ggplot2::ggplot(
            data = data.frame(x = 1:3, y = frame * 1:3),
            mapping = ggplot2::aes(x = x, y = y)
          ) +
            ggplot2::geom_point()
        }
        texHelper:::.GifWrite(
          fig = fig,
          frames = 1:3,
          name = "demo",
          fps = 2,
          path = root
        )
        unlink(
          x = file.path(root, ".setup", "latex", "figures", "gif-frames"),
          recursive = TRUE
        )
        counts <- texHelper:::.GifFrames(path = root)
        testthat::expect_identical(
          object = unname(obj = counts),
          expected = 3L
        )
      }
    )
  },
  text = "test-texHelper-gif-frames-dot"
)
