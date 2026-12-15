
<!-- README.md is generated from README.Rmd. Please edit that file -->

# ggglamr <img src="man/figures/logo.png" align="right" height="139" />

<!-- badges: start -->

<!-- badges: end -->

## Overview

ggglamr is a package that adds a quicker, more concise means of
producing ggplot plots that conform to [Glamour of
Graphics](https://www.youtube.com/watch?v=h5cTacaWE6I) specifications.

## Installation

You can install the development version of ggglamr from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("stat-241-f26/rPkgGrp3")
#> ℹ Loading metadata database✔ Loading metadata database ... done
#>  
#> → Package library at 'C:\Users\maeve\AppData\Local\Temp\RtmpsLgWoa\temp_libpath608074821b8a'.
#> → Will install 22 packages.
#> → Will update 1 package.
#> → Will download 19 CRAN packages (18.57 MB), cached: 4 (14.01 MB).
#> + cli                      3.6.6     [dl] (1.41 MB)
#> + curl                     8.3.0     
#> + farver                   2.1.2     [dl] (1.52 MB)
#> + ggglamr      0.0.0.901 → 0.0.0.901 [bld][cmp] (GitHub: c253d6a)
#> + ggplot2                  4.0.5     
#> + ggridges                 0.5.7     [dl] (2.26 MB)
#> + glue                     1.8.1     [dl] (191.81 kB)
#> + gtable                   0.3.6     [dl] (250.95 kB)
#> + isoband                  0.3.0     [dl] (1.98 MB)
#> + jsonlite                 2.0.0     [dl] (1.11 MB)
#> + labeling                 0.4.3     [dl] (64.16 kB)
#> + lifecycle                1.0.5     [dl] (149.81 kB)
#> + R6                       2.6.1     [dl] (88.73 kB)
#> + RColorBrewer             1.1-3     [dl] (54.70 kB)
#> + rlang                    1.3.0     [dl] (1.65 MB)
#> + S7                       1.0.1     [dl] (588.00 kB)
#> + scales                   1.4.0     [dl] (878.45 kB)
#> + showtext                 0.9-8     [dl] (322.61 kB)
#> + showtextdb               3.0       [dl] (2.01 MB)
#> + sysfonts                 0.8.9     [dl] (2.50 MB)
#> + vctrs                    0.7.4     
#> + viridisLite              0.4.3     [dl] (1.30 MB)
#> + withr                    3.0.3     [dl] (235.25 kB)
#> ℹ Getting 19 pkgs (18.57 MB), 4 (14.01 MB) cached
#> ✔ Cached copy of R6 2.6.1 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of RColorBrewer 1.1-3 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of S7 1.0.1 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of cli 3.6.6 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of farver 2.1.2 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of ggridges 0.5.7 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of glue 1.8.1 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of gtable 0.3.6 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of isoband 0.3.0 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of jsonlite 2.0.0 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of labeling 0.4.3 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of lifecycle 1.0.5 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of rlang 1.3.0 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of scales 1.4.0 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of showtext 0.9-8 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of showtextdb 3.0 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of sysfonts 0.8.9 (x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of viridisLite 0.4.3 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Cached copy of withr 3.0.3 (i386+x86_64-w64-mingw32) is the latest build
#> ✔ Got ggglamr 0.0.0.901 (source) (59.77 kB)
#> ✔ Installed R6 2.6.1  (485ms)
#> ✔ Installed RColorBrewer 1.1-3  (511ms)
#> ✔ Installed S7 1.0.1  (662ms)
#> ✔ Installed cli 3.6.6  (696ms)
#> ✔ Installed farver 2.1.2  (758ms)
#> ✔ Installed glue 1.8.1  (1.1s)
#> ✔ Installed ggridges 0.5.7  (1.3s)
#> ✔ Installed labeling 0.4.3  (1.3s)
#> ✔ Installed curl 8.3.0  (1.5s)
#> ✔ Installed isoband 0.3.0  (1.5s)
#> ✔ Installed gtable 0.3.6  (1.6s)
#> ✔ Installed ggplot2 4.0.5  (1.8s)
#> ✔ Installed showtextdb 3.0  (1.6s)
#> ✔ Installed showtext 0.9-8  (1.7s)
#> ✔ Installed scales 1.4.0  (1.8s)
#> ✔ Installed lifecycle 1.0.5  (1.9s)
#> ✔ Installed rlang 1.3.0  (1.9s)
#> ✔ Installed vctrs 0.7.4  (1.9s)
#> ✔ Installed jsonlite 2.0.0  (2.1s)
#> ✔ Installed sysfonts 0.8.9  (2s)
#> ✔ Installed viridisLite 0.4.3  (1.1s)
#> ✔ Installed withr 3.0.3  (996ms)
#> ℹ Packaging ggglamr 0.0.0.901
#> ✔ Packaged ggglamr 0.0.0.901 (957ms)
#> ℹ Building ggglamr 0.0.0.901
#> ✔ Built ggglamr 0.0.0.901 (4.9s)
#> ✔ Installed ggglamr 0.0.0.901 (github::stat-241-f26/rPkgGrp3@c253d6a) (488ms)
#> ✔ 1 pkg + 22 deps: upd 1, added 22, dld 1 (NA B) [24.5s]
```

Alternatively, you can install it from CRAN with…

## Usage

Most functions in ggglamr are based around ggplot’s theme() functions,
and they should be placed either before or after the theme() function in
a ggplot call.

## Examples

Here is an example of a plot that follows the Glamour of Graphics
specifications using ggglamr:

``` r
library(ggglamr)

example <- CDCUSREGIONS |> 
  dplyr::filter(YearStart == "2023") |>
 dplyr::filter(!LocationDesc %in% c("Kentucky", "Pennsylvania")) |>
  ggplot2::ggplot(ggplot2::aes(
    x = stats::reorder(LocationDesc, DataValue), 
    y = DataValue, 
    fill = stats::reorder(LocationDesc, DataValue)
  )) + 
  ggplot2::geom_col(color = "#2B2D42") +
  ggplot2::geom_text(ggplot2::aes(label = round(DataValue), y = DataValue + .5), 
                    size = 2, 
                    color = "#2B2D42") +
  ggplot2::scale_y_continuous(breaks = seq(0, 30, by = 1), 
                              expand = ggplot2::expansion(mult = c(0, 0.05))) +
  ggplot2::labs(
    x = "State or Territory", 
    y = "Percentage Prevalence of Smoking", 
    title = "Percentage Prevalence of Smoking in The US in 2023",
    subtitle = "Data Was Collected By The Center For Disease Control",
    caption = "Every State And Territory is Represented Except For Kentucky and Pennsylvania"
  ) +
    theme_glamr_white() +
  ggplot2::theme(
    legend.position = "none",
axis.text.x = ggplot2::element_text(angle = 45, hjust = 1)) +
theme_typography(title_font_name = "Lora", 
                  title_font_family = "Lora", title_size = 14, face_title = "bold", axis_text_size = 6) +
theme_align()

example
```

<img src="man/figures/README-pressure-1.png" alt="" width="100%" />
