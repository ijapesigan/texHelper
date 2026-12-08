## ---- test-texHelper-inline-missing-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "hook set only without results"),
      code = {
        testthat::skip_if_not_installed(pkg = "knitr")
        old <- knitr::knit_hooks$get(name = "evaluate.inline")
        texHelper:::.InlineMissing(values = list(a = 1))
        testthat::expect_identical(
          object = knitr::knit_hooks$get(name = "evaluate.inline"),
          expected = old
        )
        texHelper:::.InlineMissing(values = NULL)
        hook <- knitr::knit_hooks$get(name = "evaluate.inline")
        testthat::expect_identical(
          object = hook(code = "1 + 1"),
          expected = "??"
        )
        knitr::knit_hooks$set(evaluate.inline = old)
      }
    )
  },
  text = "test-texHelper-inline-missing-dot"
)
