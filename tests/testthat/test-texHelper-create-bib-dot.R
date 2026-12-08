## ---- test-texHelper-create-bib-dot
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
        dir.create(path = output)
        writeLines(
          text = "@Book{a, title = {A}}",
          con = file.path(input, "a.bib")
        )
        writeLines(
          text = "@Book{b, title = {B}}",
          con = file.path(input, "b.bib")
        )
        texHelper:::.CreateBib(
          path = input,
          output_path = output
        )
        testthat::expect_true(
          object = file.exists(file.path(output, "bib.bib"))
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
      desc = paste(text, "no folder or no bib files writes nothing"),
      code = {
        tmp <- tempfile()
        dir.create(path = tmp)
        texHelper:::.CreateBib(
          path = file.path(tmp, "missing"),
          output_path = tmp
        )
        texHelper:::.CreateBib(
          path = tmp,
          output_path = tmp
        )
        testthat::expect_false(
          object = file.exists(file.path(tmp, "bib.bib"))
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
  },
  text = "test-texHelper-create-bib-dot"
)
