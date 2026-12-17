# Quickly Make Plot Fonts Easy to Read and Aesthetically Pleasing

Theme_typography changes text font, face, size, and color for a plot. It
imports google fonts and can change font for both titles and other plot
text seperately. Font face for the plot's titles and plot text can both
be seperately changed as well. Text size for the plot can be changed in
relation to the plot's title size. Color for the entire plot's text is
easily changed through the color arguement.

## Usage

``` r
theme_typography(
  title_font_name = "Lora",
  title_font_family = "Lora",
  axis_font_name = "Merriweather",
  axis_font_family = "Merriweather",
  title_size = 12,
  subtitle_size = title_size - 2,
  caption_size = title_size - 4,
  axis_size = title_size - 2,
  axis_text_size = title_size - 4,
  face_title = "plain",
  face_text = "plain",
  color = "#2B2D42",
  ...
)
```

## Arguments

- title_font_name:

  A character vector that corresponds to a google font name. Default is
  Lora.

- title_font_family:

  A character vector that corresponds to a google font family. Default
  is Lora.

- axis_font_name:

  A character vector that corresponds to a google font name. Default is
  Merriweather.

- axis_font_family:

  A character vector that corresponds to a google font family. Default
  is Merriweather.

- title_size:

  A numeric vector of any length greater than zero. Default is 12.

- subtitle_size:

  A numeric vector of any length greater than zero. Default is 2 less
  than title size.

- caption_size:

  A numeric vector of any length greater than zero. Default is 4 less
  than title size.

- axis_size:

  A numeric vector of any length greater than zero. Default is 2 less
  than title size.

- axis_text_size:

  A numeric vector of any length greater than zero. Default is 4 less
  than title size.

- face_title:

  A character vector that changes the text style of title, caption, and
  subtitle. Accepts ggplot face arguements: plain, italic, bold,
  bold.italic. Default is plain.

- face_text:

  A character vector that changes the text style of axis titles and
  text. Accepts ggplot face arguements: plain, italic, bold,
  bold.italic. Default is plain.

- color:

  A character vector with a length of one. Element represents the color
  of the plot's text. Default is "#2B2D42".

- ...:

  Additional arguements passed to theme().

## Value

A theme arguement.

## Examples

``` r
# default behaviour
typography <- CDCUSREGIONS |> 
dplyr::filter(LocationDesc == "Texas") |>
 ggplot2::ggplot(ggplot2::aes(
   x = YearStart, 
   y = DataValue, 
   fill = "Steelblue"
 )) + 
 ggplot2::geom_point(shape = 21, size = 2, color = "black", fill = "Steelblue") +
 ggplot2::geom_smooth(color = "Steelblue", method = "loess", span = 1.5, se = FALSE) +
 ggplot2::geom_text(ggplot2::aes(x = YearStart, y = DataValue, label = round(DataValue, 1)), 
                                 vjust = -0.8, hjust = 0.5, family = "Lora") +
 ggplot2::scale_y_continuous(breaks = seq(0, 30, by = .5), 
                             expand = ggplot2::expansion(mult = c(0, 0.05))) +
 ggplot2::labs(
   x = "Year", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in Oregon from 2019 to 2023",
   subtitle = "Data Was Collected By The Center For Disease Control"
 ) +
 ggplot2::theme(
   legend.position = "none",
   axis.text.x = ggplot2::element_text(angle = 45, hjust = 1)) +
   theme_typography()
 

print(typography)
#> `geom_smooth()` using formula = 'y ~ x'


# a plot without theme_typography
notypography <- CDCUSREGIONS |> 
dplyr::filter(LocationDesc == "Texas") |>
 ggplot2::ggplot(ggplot2::aes(
   x = YearStart, 
   y = DataValue, 
   fill = "Steelblue"
 )) + 
 ggplot2::geom_point(shape = 21, size = 2, color = "black", fill = "Steelblue") +
 ggplot2::geom_smooth(color = "Steelblue", method = "loess", span = 1.5, se = FALSE) +
 ggplot2::geom_text(ggplot2::aes(x = YearStart, y = DataValue, label = round(DataValue, 1)), 
                                 vjust = -0.8, hjust = 0.5) +
 ggplot2::scale_y_continuous(breaks = seq(0, 30, by = .5), 
                             expand = ggplot2::expansion(mult = c(0, 0.05))) +
 ggplot2::labs(
   x = "Year", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in Oregon from 2019 to 2023",
   subtitle = "Data Was Collected By The Center For Disease Control"
 ) +
 ggplot2::theme(
   legend.position = "none",
   axis.text.x = ggplot2::element_text(angle = 45, hjust = 1))

 print(notypography)
#> `geom_smooth()` using formula = 'y ~ x'


# supply different font sizes, color, and font
typography2 <- CDCUSREGIONS |> 
dplyr::filter(LocationDesc == "Texas") |>
 ggplot2::ggplot(ggplot2::aes(
   x = YearStart, 
   y = DataValue, 
   fill = "Steelblue"
 )) + 
 ggplot2::geom_point(shape = 21, size = 2, color = "black", fill = "Steelblue") +
 ggplot2::geom_smooth(color = "Steelblue", method = "loess", span = 1.5, se = FALSE) +
 ggplot2::geom_text(ggplot2::aes(x = YearStart, 
                                 y = DataValue, 
                                 label = round(DataValue, 1)), 
                                 vjust = -0.8, 
                                 hjust = 0.5, 
                                 family = "playfair", 
                                 color = "Steelblue") +
 ggplot2::scale_y_continuous(breaks = seq(0, 30, by = .5), 
                             expand = ggplot2::expansion(mult = c(0, 0.05))) +
 ggplot2::labs(
   x = "Year", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in Oregon from 2019 to 2023",
   subtitle = "Data Was Collected By The Center For Disease Control"
 ) +
 ggplot2::theme(
   legend.position = "none",
   axis.text.x = ggplot2::element_text(angle = 45, hjust = 1)) +
   theme_typography(title_font_name = "Playfair Display", 
                    title_font_family = "playfair", 
                    title_size = 16, 
                    color = "Steelblue", 
                    face_title = "bold.italic")
 

print(typography2)
#> `geom_smooth()` using formula = 'y ~ x'
```
