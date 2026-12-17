# Align Ggplot Titles, Subtitles, and Captions With The Plot

Theme_alignment makes it easy to change the position of plot titles,
subtitles, and captions according to Glamor Of Graphic specifications.

## Usage

``` r
theme_align(alignment = "plot", ...)
```

## Arguments

- alignment:

  A character vector that changes title position. Accepts "plot" or
  "panel". Default is "plot".

- ...:

  Additional arguements passed to theme().

## Value

A theme arguement.

## Examples

``` r
# default behaviour
aligned <- CDCUSREGIONS |> 
 dplyr::filter(YearStart == "2023") |>
 dplyr::filter(!is.na(Region)) |>
 ggplot2::ggplot(ggplot2::aes(
   x = Region, 
   y = DataValue, 
   fill = Region)
 ) + 
 ggplot2::geom_boxplot(color = "black") +
 ggplot2::scale_y_continuous(breaks = seq(0, 30, by = 1), 
                             expand = ggplot2::expansion(mult = c(0, 0.05))) +
 ggplot2::labs(
   x = "Region", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in The US in 2023",
   subtitle = "Percentage Prevalence of Smoking in The US by Region in 2023"
 ) +
 ggplot2::theme(
   plot.title = ggplot2::element_text(size = 12), 
   plot.subtitle = ggplot2::element_text(size = 10), 
   plot.caption = ggplot2::element_text(size = 8),
   legend.position = "none",
   axis.title = ggplot2::element_text(size = 10),
   axis.text.x = ggplot2::element_text(size = 8, color = "black", angle = 45, hjust = 1),
  axis.text.y = ggplot2::element_text(size = 8, color = "black")
 ) +
theme_align() +
  ggplot2::scale_fill_brewer(palette = "Set1")

print(aligned)
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).


# a plot without theme_align
unaligned <- CDCUSREGIONS |> 
 dplyr::filter(YearStart == "2023") |>
 dplyr::filter(!is.na(Region)) |>
 ggplot2::ggplot(ggplot2::aes(
   x = Region, 
   y = DataValue, 
   fill = Region)
 ) + 
 ggplot2::geom_boxplot(color = "black") +
 ggplot2::scale_y_continuous(breaks = seq(0, 30, by = 1), 
                             expand = ggplot2::expansion(mult = c(0, 0.05))) +
 ggplot2::labs(
   x = "Region", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in The US by Region in 2023",
   subtitle = "Data Was Collected By The Center For Disease Control"
 ) +
 ggplot2::theme(
   plot.title = ggplot2::element_text(size = 12), 
   plot.subtitle = ggplot2::element_text(size = 10), 
   plot.caption = ggplot2::element_text(size = 8),
   legend.position = "none",
   axis.title = ggplot2::element_text(size = 10),
   axis.text.x = ggplot2::element_text(size = 8, color = "black", angle = 45, hjust = 1),
  axis.text.y = ggplot2::element_text(size = 8, color = "black")
 ) +
  ggplot2::scale_fill_brewer(palette = "Set1")

 print(unaligned)
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
```
