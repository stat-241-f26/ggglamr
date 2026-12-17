# Removes Gridlines and Sets Background to an Offwhite Color

Theme_glamr_white sets the plot background to an offwhite color, changes
text color to dark grey, and removes gridlines.

## Usage

``` r
theme_glamr_white(
  offwhite = TRUE,
  linewidth = 1,
  secondary_color = "#2B2D42",
  ...
)
```

## Arguments

- offwhite:

  A logical vector. TRUE returns a plot with an "#fefef8" colored
  background, FALSE returns a plot with the default white background.
  Default is TRUE.

- linewidth:

  A numeric vector larger than 0 that changes the size of tick marks and
  axis lines. Default is 1.

- secondary_color:

  A character vector that corresponds to a color. Default is "#2B2D42".

- ...:

  Additional arguements passed to theme().

## Value

A theme arguement.

## Examples

``` r
# default behaviour
glamrwhite <- CDCUSREGIONS |> 
 dplyr::filter(YearStart == "2023") |>
dplyr::filter(!LocationDesc %in% c("Kentucky", "Pennsylvania")) |>
 ggplot2::ggplot(ggplot2::aes(
   x = stats::reorder(LocationDesc, DataValue), 
   y = DataValue, 
   fill = stats::reorder(LocationDesc, DataValue)
 )) + 
 ggplot2::geom_col(color = "black") +
 ggplot2::scale_y_continuous(breaks = seq(0, 30, by = 1), 
                             expand = ggplot2::expansion(mult = c(0, 0.05))) +
 ggplot2::labs(
   x = "State or Territory", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in The US in 2023",
   subtitle = "Data Was Collected By The Center For Disease Control",
   caption = "Every State And Territory Except For Kentucky and Pennsylvania is Represented."
 ) +
  theme_glamr_white() +
 ggplot2::theme(
   plot.title = ggplot2::element_text(size = 12), 
   plot.subtitle = ggplot2::element_text(size = 10), 
   plot.caption = ggplot2::element_text(size = 8),
   legend.position = "none",
   axis.title = ggplot2::element_text(size = 10),
   axis.text.x = ggplot2::element_text(size = 8, angle = 45, hjust = 1),
  axis.text.y = ggplot2::element_text(size = 8)
 )

print(glamrwhite)


# a plot without theme_glamrwhite
defaultggplot <- CDCUSREGIONS |> 
 dplyr::filter(YearStart == "2023") |>
dplyr::filter(!LocationDesc %in% c("Kentucky", "Pennsylvania")) |>
 ggplot2::ggplot(ggplot2::aes(
   x = stats::reorder(LocationDesc, DataValue), 
   y = DataValue, 
   fill = stats::reorder(LocationDesc, DataValue)
 )) + 
 ggplot2::geom_col(color = "black") +
 ggplot2::scale_y_continuous(breaks = seq(0, 30, by = 1), 
                             expand = ggplot2::expansion(mult = c(0, 0.05))) +
 ggplot2::labs(
   x = "State or Territory", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in The US in 2023",
   subtitle = "Data Was Collected By The Center For Disease Control",
   caption = "Every State And Territory Except For Kentucky and Pennsylvania is Represented."
 ) + 
ggplot2::theme_classic() +
 ggplot2::theme(
   plot.title = ggplot2::element_text(size = 12), 
   plot.subtitle = ggplot2::element_text(size = 10), 
   plot.caption = ggplot2::element_text(size = 8),
   legend.position = "none",
   axis.title = ggplot2::element_text(size = 10),
   axis.text.x = ggplot2::element_text(size = 8, color = "black", angle = 45, hjust = 1),
  axis.text.y = ggplot2::element_text(size = 8, color = "black")
 )

 print(defaultggplot)
```
