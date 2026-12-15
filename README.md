
<!-- README.md is generated from README.Rmd. Please edit that file -->

<img src="man/figures/logo.png" align="right" height="139" />

# ggglamr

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
