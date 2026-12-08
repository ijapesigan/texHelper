# Changelog

## texHelper 0.0.3

### Page numbers for response letters

- `.RevisionPages()` reads the pages that a manuscript writes at each
  `\revlabel{<key>}`, and `.RevisionPagesTex()` writes them as LaTeX
  definitions for the response letter, with a note when the pages are
  missing or stale, or when a cited key has no page. Tests for each.

## texHelper 0.0.2

### New helpers (from rProject 0.0.84)

- `.FormatNum()` gains `big` (thousands separator, `75,404` in text or
  `1{,}746.21` in math) and `missing` (returned for `NULL` and
  non-finite elements; default `"NA"`, as before), and prints a value
  that rounds to zero without a minus sign; defaults give the old
  output.
- `.FormatP()` (`= .035`, `< .001`), `.FormatCi()`, `.Stars()` and
  `.StarsPad()` (significance marks; the second padded with `\phantom`
  for table columns), `.NumberWords()` (counts below ten in words),
  `.IsMissingValue()`, and `.InlineMissing()` (every `\rinline{}` prints
  `??` when the results are absent). Tests for each.

## texHelper 0.0.1

### Initial release

- The rProject template; private `jeksterslab-psu/texTools`, public
  `ijapesigan/texHelper`.
- Eight internal helpers (`.Array()`, `.BiblatexCombined()`,
  `.CreateBib()`, `.FormatNum()`, `.PreambleBiblatex()`,
  `.PreambleCombined()`, `.Round()`, `.Tabular()`); complete roxygen
  with `@noRd`.
- Six figure helpers, moved from rProject’s template: `.FigSave()`,
  `.FigSize()`, `.FigTheme()`, `.OkabeIto()`, `.GifFrames()`,
  `.GifWrite()` (the last two were `GifFrames()` and `GifWrite()`).
- `.PreambleCombined()` is the name the Rtex templates of rProject call;
  the file is `texHelper-preamble-combined-dot.R` (the older
  `texHelper-preamble-biblatex-combined-dot.R` had a path over 100 bytes
  in rProject’s tarball).
- Tests for every function.
- Bug fix: `.BiblatexCombined()` ignored `fn_bib` and always wrote
  `bib.bib`; it now writes the file named by `fn_bib` (default
  unchanged). Its error message for a missing folder now has a space.
- Bug fix: `.FormatNum()` dropped the minus sign of negative numbers
  when `nozero = TRUE` (`-0.50` became `.50`); it now gives `-.50`.
  Padding from a common format width in vectors is trimmed before the
  zeros are removed.
