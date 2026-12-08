## ---- test-texHelper-biblatex-combined-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "combines the bib files"),
      code = {
        tmp <- tempfile()
        input <- file.path(tmp, "input")
        output <- file.path(tmp, "output")
        dir.create(path = input, recursive = TRUE)
        writeLines(
          text = "@Book{a, title = {A}}",
          con = file.path(input, "a.bib")
        )
        writeLines(
          text = "@Book{b, title = {B}}",
          con = file.path(input, "b.bib")
        )
        out <- texHelper:::.BiblatexCombined(
          path = input,
          output_path = output
        )
        testthat::expect_null(
          object = out
        )
        testthat::expect_identical(
          object = readLines(con = file.path(output, "bib.bib")),
          expected = c("@Book{a, title = {A}}", "@Book{b, title = {B}}")
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "fn_bib names the output file (regression)"),
      code = {
        tmp <- tempfile()
        input <- file.path(tmp, "input")
        output <- file.path(tmp, "output")
        dir.create(path = input, recursive = TRUE)
        writeLines(
          text = "@Book{a, title = {A}}",
          con = file.path(input, "a.bib")
        )
        texHelper:::.BiblatexCombined(
          path = input,
          output_path = output,
          fn_bib = "other.bib"
        )
        testthat::expect_true(
          object = file.exists(file.path(output, "other.bib"))
        )
        testthat::expect_false(
          object = file.exists(file.path(output, "bib.bib"))
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "errors"),
      code = {
        tmp <- tempfile()
        dir.create(path = tmp)
        testthat::expect_error(
          object = texHelper:::.BiblatexCombined(
            path = file.path(tmp, "missing"),
            output_path = tmp
          ),
          regexp = "does not exist"
        )
        testthat::expect_error(
          object = texHelper:::.BiblatexCombined(
            path = tmp,
            output_path = file.path(tmp, "output")
          ),
          regexp = "length"
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
  },
  text = "test-texHelper-biblatex-combined-dot"
)
