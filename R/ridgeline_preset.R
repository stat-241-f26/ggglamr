#' Ridge plot presets and better settings
#'
#' @param gradient Viridis palette: "A" to "H" (e.g. "magma", "viridis").
#' @param mean Boolean that allows easy plotting of mean line 
#' @param median Boolean that allows easy plotting of median line
#' @param ... Passed to geom_density_ridges_gradient().
#' @returns A list of ggplot components to add with +.
#' @export
#' 
#' @examples
#' #default behaviour
#' 
#' preset <- ggplot2::ggplot(ggridges::lincoln_weather,
#' ggplot2::aes(x = `Mean Temperature [F]`, y = Month)) +
#' ridgeline_preset(gradient = "A", median = TRUE)
#' print(preset)
#' 
#' nopreset <- ggplot2::ggplot(ggridges::lincoln_weather, 
#' ggplot2::aes(x = `Mean Temperature [F]`, y = Month)) +
#' ggridges::geom_density_ridges()
#' 
#' print(nopreset)
#' 
#' 


ridgeline_preset <- function(gradient = "viridis", mean = FALSE, median = FALSE, ...) 
  {
  validgradient <- c(
    "A", "B", "C", "D", "E", "F", "G", "H",
    "magma", "inferno", "plasma", "viridis", "cividis", "rocket", "mako", "turbo")
  
  if(!is.character(gradient) ||
     (!gradient %in% validgradient) ||
      length(gradient) != 1 ) 
    {stop("Invalid gradient. Please choose one of the following: A, B, C, D, E, F, G, or magma, inferno, plasma, viridis, ividis, rocket, mako, turbo")}
  
  line_fun <- function(x, ...) {
    lines <- c()
    if (mean)   lines <- c(lines, mean(x))
    if (median) lines <- c(lines, stats::median(x))
    lines
  }
  list(
    ggridges::geom_density_ridges_gradient(
      ggplot2::aes(fill = ggplot2::after_stat(x)), 
      quantile_lines = mean || median,
      quantile_fun = line_fun, ... ),
    ggplot2::scale_fill_viridis_c(option = gradient),
    ggplot2::theme_bw(),
    ggplot2::theme(
      panel.grid = ggplot2::element_blank(),
      panel.border = ggplot2::element_blank(), 
      axis.title.y = ggplot2::element_text(angle = 0, vjust = 1))
  )
}


