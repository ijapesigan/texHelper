# texHelper: LaTeX Table and Bibliography Helpers

## Description

Internal helpers for LaTeX output: formatting and rounding of numbers,
LaTeX array and tabular content from a matrix or data frame, and
biblatex preambles and combined `bib.bib` files from a folder of `.bib`
files. The helpers are meant to be copied by other projects (R Core
Team, 2026).

## Installation

You can install the development version of `texHelper` from
[GitHub](https://github.com/ijapesigan/texHelper) with:

\
`if`` ``(``!`[`require`](https://rdrr.io/r/base/library.html)`(`[`"pak"`](https://pak.r-lib.org/)`)``)`` `[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``"pak"``)`\
`pak``::`[`pkg_install`](https://pak.r-lib.org/reference/pkg_install.html)`(``"ijapesigan/texHelper"``)`

## Example

The functions are internal and are reached with `:::`.

\
[`library`](https://rdrr.io/r/base/library.html)`(``package ``=`` ``"texHelper"``)`

Format and round numbers.

\
`texHelper``:::``.Round``(``x ``=`` ``3.14159``, digits ``=`` ``2``)`\
`#> [1] "3.14"`\
`texHelper``:::``.FormatNum``(``x ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.5``, ``-``0.25``)``, digits ``=`` ``2``)`\
`#> [1] ".50"  "-.25"`

Create LaTeX array and tabular content from a matrix.

\
`x`` ``<-`` `[`matrix`](https://rdrr.io/r/base/matrix.html)`(``data ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``, ``2``, ``3``, ``4``)``, nrow ``=`` ``2``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``texHelper``:::``.Array``(``x ``=`` ``x``, digits ``=`` ``1``)``)`\
`#> \begin{array}{cc}`\
`#> 1.0 & 3.0 \\2.0 & 4.0 \\`\
`#> \end{array}`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``texHelper``:::``.Tabular``(``x ``=`` ``x``, digits ``=`` ``1``)``)`\
`#> $1.0$ & $3.0$ \\$2.0$ & $4.0$ \\`

Create a biblatex preamble from a folder of `.bib` files.

\
`root`` ``<-`` `[`tempfile`](https://rdrr.io/r/base/tempfile.html)`(``)`\
[`dir.create`](https://rdrr.io/r/base/files2.html)`(``path ``=`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(``root``, ``"bib"``)``, recursive ``=`` ``TRUE``)`\
[`writeLines`](https://rdrr.io/r/base/writeLines.html)`(`\
`  text ``=`` ``"@Book{a, title = {A}}"``,`\
`  con ``=`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(``root``, ``"bib"``, ``"a.bib"``)`\
`)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(`\
`  ``texHelper``:::``.PreambleCombined``(`\
`    path ``=`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(``root``, ``"bib"``)``,`\
`    output_path ``=`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(``root``, ``"out"``)`\
`  ``)`\
`)`\
`#> `\
`#> \usepackage[style=apa,sortcites=true,sorting=nyt,backend=biber,labeldate=year]{biblatex}`\
`#> \DeclareLanguageMapping{american}{american-apa}`\
`#> `\
`#> \addbibresource{/tmp/Rtmp2JX3xb/filecb71f43c582/out/bib.bib}`\
`#> `\
`#> \DeclareSourcemap{`\
`#> \maps[datatype = bibtex]{`\
`#> \map{`\
`#> \step[fieldset = addendum, null]`\
`#> \step[fieldset = note, null]`\
`#> \step[fieldset = annotation, null]`\
`#> }`\
`#> }`\
`#> }`\
[`unlink`](https://rdrr.io/r/base/unlink.html)`(``x ``=`` ``root``, recursive ``=`` ``TRUE``)`

## Documentation

See [GitHub Pages](https://ijapesigan.github.io/texHelper) for package
documentation.

## References

R Core Team. (2026). *R: A language and environment for statistical
computing*. R Foundation for Statistical Computing.
<https://www.R-project.org/>
