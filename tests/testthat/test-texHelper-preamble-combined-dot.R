## ---- test-texHelper-preamble-combined-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "known values"),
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
        out <- texHelper:::.PreambleCombined(
          path = input,
          output_path = output
        )
        testthat::expect_type(
          object = out,
          type = "character"
        )
        testthat::expect_true(
          object = grepl(
            pattern = paste0(
              "\\usepackage[style=apa,sortcites=true,sorting=nyt,",
              "backend=biber,labeldate=year]{biblatex}"
            ),
            x = out,
            fixed = TRUE
          )
        )
        testthat::expect_true(
          object = grepl(
            pattern = paste0(
              "\\addbibresource{",
              file.path(output, "bib.bib"),
              "}"
            ),
            x = out,
            fixed = TRUE
          )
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
      desc = paste(text, "fn_bib and options"),
      code = {
        tmp <- tempfile()
        input <- file.path(tmp, "input")
        output <- file.path(tmp, "output")
        dir.create(path = input, recursive = TRUE)
        writeLines(
          text = "@Book{a, title = {A}}",
          con = file.path(input, "a.bib")
        )
        out <- texHelper:::.PreambleCombined(
          path = input,
          output_path = output,
          sortcites = FALSE,
          map = FALSE,
          maxcitenames = TRUE,
          fn_bib = "other.bib"
        )
        testthat::expect_true(
          object = file.exists(file.path(output, "other.bib"))
        )
        testthat::expect_true(
          object = grepl(
            pattern = "sortcites=false,sorting=nyt,backend=biber,maxcitenames",
            x = out,
            fixed = TRUE
          )
        )
        testthat::expect_false(
          object = grepl(
            pattern = "DeclareSourcemap",
            x = out,
            fixed = TRUE
          )
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "no folder or no bib files gives empty"),
      code = {
        tmp <- tempfile()
        dir.create(path = tmp)
        testthat::expect_identical(
          object = texHelper:::.PreambleCombined(
            path = file.path(tmp, "missing"),
            output_path = tmp
          ),
          expected = ""
        )
        testthat::expect_identical(
          object = texHelper:::.PreambleCombined(
            path = tmp,
            output_path = tmp
          ),
          expected = ""
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
  },
  text = "test-texHelper-preamble-combined-dot"
)
