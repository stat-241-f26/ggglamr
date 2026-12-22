# ggglamr

### 12/15/2026

## Set up your environment

``` r

library(ggplot2)
library(dplyr)
#> 
#> Attaching package: 'dplyr'
#> The following objects are masked from 'package:stats':
#> 
#>     filter, lag
#> The following objects are masked from 'package:base':
#> 
#>     intersect, setdiff, setequal, union
library(ggglamr)
```

## Visualizations

### ggplot without ggglamr

Make a ggplot like normal: Take your data set (in this case CDC data)
and filter it so that you are just working with what you want to plot.
Then use ggplot2 and map your aesthetics.

``` r


vignette <- CDCUSREGIONS |> 
  filter(LocationDesc == "Oregon") |>
  ggplot(aes(
    x = YearStart, 
    y = DataValue, 
    fill = YearStart
  )) + 
  geom_col(color = "#2B2D42") +
  geom_text(aes(label = round(DataValue, 1), y = DataValue + .5), 
                    size = 6, 
                    color = "#2B2D42") +
  scale_y_continuous(breaks = seq(0, 30, by = 1), 
                              expand = expansion(mult = c(0, 0.05))) +
  labs(
    x = "Year Of Data Collection", 
    y = "Percentage Prevalence of Smoking", 
    title = "Percentage Prevalence of Smoking in The Oregon from 2019-2023",
    subtitle = "Data Was Collected By The Center For Disease Control"
  )

vignette
```

![](ggglamr_files/figure-html/basic%20ggplot%20example-1.png)

### Adding ggglamr themes

Using theme_glamr_white(), you are able to cleanly change the background
color, the line thickness, and the background of the graph away from the
ggplot defaults.

``` r


vignette <- CDCUSREGIONS |> 
  filter(LocationDesc == "Oregon") |>
  ggplot(aes(
    x = YearStart, 
    y = DataValue, 
    fill = YearStart
  )) + 
  geom_col(color = "#2B2D42") +
  geom_text(aes(label = round(DataValue, 1), y = DataValue + .5), 
                    size = 6, 
                    color = "#2B2D42") +
  scale_y_continuous(breaks = seq(0, 30, by = 1), 
                              expand = expansion(mult = c(0, 0.05))) +
  labs(
    x = "Year Of Data Collection", 
    y = "Percentage Prevalence of Smoking", 
    title = "Percentage Prevalence of Smoking in The Oregon from 2019-2023",
    subtitle = "Data Was Collected By The Center For Disease Control"
  ) +
    theme_glamr_white()

vignette
```

![](ggglamr_files/figure-html/adding%20ggglamr-1.png)

### Font upgrades with theme_typography

We can make some final changes to the theme to perfect our graph, like
removing the legend that is redundant to the x axis labels, and use the
theme_typography function to quickly and easily adjust the fonts.

``` r


vignette <- CDCUSREGIONS |> 
  filter(LocationDesc == "Oregon") |>
  ggplot(aes(
    x = YearStart, 
    y = DataValue, 
    fill = YearStart
  )) + 
  geom_col(color = "#2B2D42") +
  geom_text(aes(label = round(DataValue, 1), y = DataValue + .5), 
                    size = 6, 
                    color = "#2B2D42") +
  scale_y_continuous(breaks = seq(0, 30, by = 1), 
                              expand = expansion(mult = c(0, 0.05))) +
  labs(
    x = "Year Of Data Collection", 
    y = "Percentage Prevalence of Smoking", 
    title = "Percentage Prevalence of Smoking in The Oregon from 2019-2023",
    subtitle = "Data Was Collected By The Center For Disease Control"
  ) +
    theme_glamr_white() +
  theme(
    legend.position = "none",
axis.text.x = element_text(hjust = 1)) +
theme_typography(title_font_name = "Lora", 
                  title_font_family = "Lora", title_size = 14, face_title = "bold", axis_text_size = 12)

vignette
```

![](ggglamr_files/figure-html/finalizing%20theme-1.png)

### Aligning the plot with theme_align()

Using theme_align() on the default settings, we can quickly adjust the
title text to left align and make the whole thing look much better.

``` r


vignette <- CDCUSREGIONS |> 
  filter(LocationDesc == "Oregon") |>
  ggplot(aes(
    x = YearStart, 
    y = DataValue, 
    fill = YearStart
  )) + 
  geom_col(color = "#2B2D42") +
  geom_text(aes(label = round(DataValue, 1), y = DataValue + .5), 
                    size = 6, 
                    color = "#2B2D42") +
  scale_y_continuous(breaks = seq(0, 30, by = 1), 
                              expand = expansion(mult = c(0, 0.05))) +
  labs(
    x = "Year Of Data Collection", 
    y = "Percentage Prevalence of Smoking", 
    title = "Percentage Prevalence of Smoking in The Oregon from 2019-2023",
    subtitle = "Data Was Collected By The Center For Disease Control"
  ) +
    theme_glamr_white() +
  theme(
    legend.position = "none",
axis.text.x = element_text(hjust = 1)) +
theme_typography(title_font_name = "Lora", 
                  title_font_family = "Lora", title_size = 14, face_title = "bold", axis_text_size = 12) + 
theme_align()

vignette
```

![](ggglamr_files/figure-html/alignment-1.png)

\`\`\`
