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
 ggplot2::labs(
   x = "Year", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in Texas from 2019 to 2023",
   subtitle = "Data Was Collected By The Center For Disease Control"
 ) +
 ggplot2::theme(
   legend.position = "none")
   theme_typography()
#> <theme>List of 5
#>  $ axis.title   : <ggplot2::element_text>
#>   ..@ family       : chr "Merriweather"
#>   ..@ face         : chr "plain"
#>   ..@ italic       : chr NA
#>   ..@ fontweight   : num NA
#>   ..@ fontwidth    : num NA
#>   ..@ colour       : chr "#2B2D42"
#>   ..@ size         : num 10
#>   ..@ hjust        : NULL
#>   ..@ vjust        : NULL
#>   ..@ angle        : NULL
#>   ..@ lineheight   : NULL
#>   ..@ margin       : NULL
#>   ..@ debug        : NULL
#>   ..@ inherit.blank: logi FALSE
#>  $ axis.text    : <ggplot2::element_text>
#>   ..@ family       : chr "Merriweather"
#>   ..@ face         : chr "plain"
#>   ..@ italic       : chr NA
#>   ..@ fontweight   : num NA
#>   ..@ fontwidth    : num NA
#>   ..@ colour       : chr "#2B2D42"
#>   ..@ size         : num 8
#>   ..@ hjust        : NULL
#>   ..@ vjust        : NULL
#>   ..@ angle        : NULL
#>   ..@ lineheight   : NULL
#>   ..@ margin       : NULL
#>   ..@ debug        : NULL
#>   ..@ inherit.blank: logi FALSE
#>  $ plot.title   : <ggplot2::element_text>
#>   ..@ family       : chr "Lora"
#>   ..@ face         : chr "plain"
#>   ..@ italic       : chr NA
#>   ..@ fontweight   : num NA
#>   ..@ fontwidth    : num NA
#>   ..@ colour       : chr "#2B2D42"
#>   ..@ size         : num 12
#>   ..@ hjust        : NULL
#>   ..@ vjust        : NULL
#>   ..@ angle        : NULL
#>   ..@ lineheight   : NULL
#>   ..@ margin       : NULL
#>   ..@ debug        : NULL
#>   ..@ inherit.blank: logi FALSE
#>  $ plot.subtitle: <ggplot2::element_text>
#>   ..@ family       : chr "Lora"
#>   ..@ face         : chr "plain"
#>   ..@ italic       : chr NA
#>   ..@ fontweight   : num NA
#>   ..@ fontwidth    : num NA
#>   ..@ colour       : chr "#2B2D42"
#>   ..@ size         : num 10
#>   ..@ hjust        : NULL
#>   ..@ vjust        : NULL
#>   ..@ angle        : NULL
#>   ..@ lineheight   : NULL
#>   ..@ margin       : NULL
#>   ..@ debug        : NULL
#>   ..@ inherit.blank: logi FALSE
#>  $ plot.caption : <ggplot2::element_text>
#>   ..@ family       : chr "Lora"
#>   ..@ face         : chr "plain"
#>   ..@ italic       : chr NA
#>   ..@ fontweight   : num NA
#>   ..@ fontwidth    : num NA
#>   ..@ colour       : chr "#2B2D42"
#>   ..@ size         : num 8
#>   ..@ hjust        : NULL
#>   ..@ vjust        : NULL
#>   ..@ angle        : NULL
#>   ..@ lineheight   : NULL
#>   ..@ margin       : NULL
#>   ..@ debug        : NULL
#>   ..@ inherit.blank: logi FALSE
#>  - attr(*, "class")= chr "gg"
#>  @ complete: logi FALSE
#>  @ validate: logi TRUE
 

print(typography)


# \donttest{
# supply different font sizes, color, and font
typography2 <- CDCUSREGIONS |> 
dplyr::filter(LocationDesc == "Texas") |>
 ggplot2::ggplot(ggplot2::aes(
   x = YearStart, 
   y = DataValue, 
   fill = "Steelblue"
 )) + 
 ggplot2::geom_point(shape = 21, size = 2, color = "black", fill = "Steelblue") +
 ggplot2::labs(
   x = "Year", 
   y = "Percentage Prevalence of Smoking", 
   title = "Percentage Prevalence of Smoking in Texas from 2019 to 2023",
   subtitle = "Data Was Collected By The Center For Disease Control"
 ) +
 ggplot2::theme(
   legend.position = "none") +
   theme_typography(title_font_name = "Playfair Display", 
                    title_font_family = "playfair", 
                    title_size = 16, 
                    color = "Steelblue", 
                    face_title = "bold.italic")
 

print(typography2)# }
```
