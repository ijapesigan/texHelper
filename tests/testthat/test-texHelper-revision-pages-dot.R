## ---- test-texHelper-revision-pages-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "reads the view and the pages"),
      code = {
        tmp <- tempfile()
        dir.create(path = file.path(tmp, "pdf"), recursive = TRUE)
        rtex <- file.path(tmp, "paper.Rtex")
        csv <- file.path(tmp, "pdf", "paper-revpages.csv")
        writeLines(text = "text", con = rtex)
        writeLines(
          text = c("view,clean", "system,4", "rq, 7", "system,9", ""),
          con = csv
        )
        now <- Sys.time()
        Sys.setFileTime(path = rtex, time = now - 60)
        Sys.setFileTime(path = csv, time = now)
        testthat::expect_identical(
          object = texHelper:::.RevisionPages(
            manuscript = "paper",
            path = tmp
          ),
          expected = list(
            view = "clean",
            pages = c(system = "4", rq = "7"),
            stale = FALSE
          )
        )
        Sys.setFileTime(path = rtex, time = now + 60)
        testthat::expect_true(
          object = texHelper:::.RevisionPages(
            manuscript = "paper",
            path = tmp
          )$stale
        )
        unlink(
          x = tmp,
          recursive = TRUE
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "no file"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.RevisionPages(
            manuscript = "paper",
            path = tempfile()
          ),
          expected = list(
            view = NA_character_,
            pages = character(length = 0),
            stale = FALSE
          )
        )
      }
    )
  },
  text = "test-texHelper-revision-pages-dot"
)
