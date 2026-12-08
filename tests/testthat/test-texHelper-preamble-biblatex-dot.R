## ---- test-texHelper-preamble-biblatex-dot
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
        dir.create(path = tmp)
        writeLines(
          text = "@Book{a, title = {A}}",
          con = file.path(tmp, "bib.bib")
        )
        out <- texHelper:::.PreambleBiblatex(path = tmp)
        testthat::expect_type(
          object = out,
          type = "character"
        )
        testthat::expect_length(
          object = out,
          n = 1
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
              file.path(tmp, "bib.bib"),
              "}"
            ),
            x = out,
            fixed = TRUE
          )
        )
        testthat::expect_true(
          object = grepl(
            pattern = "\\step[fieldset = note, null]",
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
      desc = paste(text, "options"),
      code = {
        tmp <- tempfile()
        dir.create(path = tmp)
        writeLines(
          text = "@Book{a, title = {A}}",
          con = file.path(tmp, "bib.bib")
        )
        out <- texHelper:::.PreambleBiblatex(
          path = tmp,
          style = "reading",
          sortcites = FALSE,
          sorting = "none",
          map = FALSE,
          maxcitenames = TRUE
        )
        testthat::expect_true(
          object = grepl(
            pattern = paste0(
              "style=reading,sortcites=false,sorting=none,",
              "backend=biber,maxcitenames=100,labeldate=year"
            ),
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
      desc = paste(text, "no folder or file gives \"\""),
      code = {
        tmp <- tempfile()
        dir.create(path = tmp)
        testthat::expect_identical(
          object = texHelper:::.PreambleBiblatex(
            path = file.path(tmp, "missing")
          ),
          expected = ""
        )
        testthat::expect_identical(
          object = texHelper:::.PreambleBiblatex(path = tmp),
          expected = ""
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
  },
  text = "test-texHelper-preamble-biblatex-dot"
)
