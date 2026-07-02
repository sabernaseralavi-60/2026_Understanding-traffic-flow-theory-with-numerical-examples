# Understanding Traffic Flow Theory

*A Modern, Example-Driven Journey from a Single Car to the Whole Network*

by [Seyed Saber Naseralavi](https://github.com/sabernaseralavi-60)

This repository contains the full source of an open, example-driven
introduction to traffic flow theory, written as a [Quarto](https://quarto.org)
book (in the spirit of [*R for Data Science*](https://github.com/hadley/r4ds))
and built entirely with R.

- 📖 **Read online:** https://sabernaseralavi-60.github.io/2026_Understanding-traffic-flow-theory-with-numerical-examples/
- 📄 **PDF edition:** available from the same site, or build it locally (see below)

## What's in the book

Twelve short chapters, organized by *scale* — starting with a single driver
and zooming out to a whole road network — each built around fully worked
numerical examples with runnable R code, not just derivations:

1. Why Traffic Flow Theory?
2. The Three Numbers That Describe Traffic
3. Gaps in the Stream
4. Chasing the Car Ahead
5. From Individuals to Streams
6. The Fundamental Diagram
7. Waves in the Traffic Stream
8. When Traffic Stops
9. Capacity and Level of Service
10. Signals and Intersections
11. Data-Driven Traffic Flow
12. Epilogue

## Building the book yourself

Requirements: [R](https://www.r-project.org/) (4.4+), [Quarto](https://quarto.org)
(1.5+), and a LaTeX distribution (e.g. [TinyTeX](https://yihui.org/tinytex/),
`quarto install tinytex`) for the PDF edition.

```r
install.packages(c(
  "tidyverse", "deSolve", "patchwork", "kableExtra",
  "gt", "scales", "tidymodels", "downlit", "xml2"
))
```

Then, from the repository root:

```sh
quarto render
```

HTML and PDF output are written to `_book/`. To republish the HTML edition
to GitHub Pages:

```sh
quarto publish gh-pages
```

## Repository layout

```
_quarto.yml              # book configuration
index.qmd                # preface
about-the-author.qmd      # author bio
01-....qmd ... 12-....qmd # chapters
R/theme_traffic.R         # shared ggplot2 theme/palette used in every chapter
R/generate_cover.R        # script that produced images/cover.png
styles/                   # HTML (SCSS) and PDF (LaTeX) styling
files/CV_Saber.pdf        # the author's full CV
```

## License

R code (in code chunks, `R/`, and standalone scripts) is released under the
[MIT license](LICENSE). The book's text and figures are © 2026 Seyed Saber
Naseralavi, licensed under
[CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/).
