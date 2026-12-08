## ---- test-texHelper-number-words-dot
lapply(
  X = 1,
  FUN = function(i,
                 text) {
    testthat::skip_on_cran()
    message(text)

    testthat::test_that(
      desc = paste(text, "words below ten"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.NumberWords(n = 0),
          expected = "zero"
        )
        testthat::expect_identical(
          object = texHelper:::.NumberWords(n = 5),
          expected = "five"
        )
        testthat::expect_identical(
          object = texHelper:::.NumberWords(
            n = 4,
            capital = TRUE
          ),
          expected = "Four"
        )
      }
    )
    testthat::test_that(
      desc = paste(text, "digits from ten"),
      code = {
        testthat::expect_identical(
          object = texHelper:::.NumberWords(n = 10),
          expected = "10"
        )
        testthat::expect_identical(
          object = texHelper:::.NumberWords(n = 1474),
          expected = "1,474"
        )
        testthat::expect_identical(
          object = texHelper:::.NumberWords(n = 2.5),
          expected = "2.5"
        )
        testthat::expect_identical(
          object = texHelper:::.NumberWords(n = NULL),
          expected = "NA"
        )
      }
    )
  },
  text = "test-texHelper-number-words-dot"
)
