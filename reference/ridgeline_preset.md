# Ridge plot presets and better settings

Ridge plot presets and better settings

## Usage

``` r
ridgeline_preset(gradient = "viridis", mean = FALSE, median = FALSE, ...)
```

## Arguments

- gradient:

  Viridis palette: "A" to "H" (e.g. "magma", "viridis").

- mean:

  Boolean that allows easy plotting of mean line

- median:

  Boolean that allows easy plotting of median line

- ...:

  Passed to geom_density_ridges_gradient().

## Value

A list of ggplot components to add with +.

## Examples

``` r
#default behaviour

preset <- ggplot2::ggplot(ggridges::lincoln_weather,
ggplot2::aes(x = `Mean Temperature [F]`, y = Month)) +
ridgeline_preset(gradient = "A", median = TRUE)
print(preset)
#> Picking joint bandwidth of 3.37


nopreset <- ggplot2::ggplot(ggridges::lincoln_weather, 
ggplot2::aes(x = `Mean Temperature [F]`, y = Month)) +
ggridges::geom_density_ridges()

print(nopreset)
#> Picking joint bandwidth of 3.37


```
