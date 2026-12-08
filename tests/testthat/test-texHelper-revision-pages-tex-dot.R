## ---- test-texHelper-revision-pages-tex-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)
    letter <- tempfile(fileext = ".Rtex")
    writeLines(
      text = c(
        "% \\pp{commented}",
        "We added a section (\\pp{system}), 5\\% longer (\\pg{rq}).",
        "See \\pp{system} again."
      ),
      con = letter
    )

    testthat::test_that(
      desc = paste(text, "every cited key has a page"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.RevisionPagesTex(
            pages = list(
              view = "tracked",
              pages = c(system = "4", rq = "7"),
              stale = FALSE
            ),
            letter = letter
          ),
          expected = c(
            "\\makeatletter",
            "\\def\\revview{tracked-changes}",
            "\\@namedef{revpage@system}{4}",
            "\\@namedef{revpage@rq}{7}",
            "\\makeatother",
            "\\newcommand{\\revpagenote}{}"
          )
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "stale pages and a key without a page"),
      code = {
        out <- texHelper:::.RevisionPagesTex(
          pages = list(
            view = "clean",
            pages = c(system = "4"),
            stale = TRUE
          ),
          letter = letter
        )
        note <- out[length(x = out)]
        testthat::expect_true(
          object = "\\def\\revview{clean}" %in% out
        )
        testthat::expect_match(
          object = note,
          regexp = "\\todo[inline]{",
          fixed = TRUE
        )
        testthat::expect_match(
          object = note,
          regexp = "earlier build",
          fixed = TRUE
        )
        testthat::expect_match(
          object = note,
          regexp = "for: \\texttt{\\detokenize{rq}}.",
          fixed = TRUE
        )
        testthat::expect_false(
          object = grepl(pattern = "commented", x = note, fixed = TRUE)
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "no pages"),
      code = {
        out <- texHelper:::.RevisionPagesTex(
          pages = list(
            view = NA_character_,
            pages = character(length = 0),
            stale = FALSE
          ),
          letter = letter
        )
        testthat::expect_true(
          object = "\\def\\revview{??}" %in% out
        )
        testthat::expect_false(
          object = any(grepl(pattern = "@namedef", x = out, fixed = TRUE))
        )
        testthat::expect_match(
          object = out[length(x = out)],
          regexp = "not available",
          fixed = TRUE
        )
      }
    )
    unlink(x = letter)
  },
  text = "test-texHelper-revision-pages-tex-dot"
)
