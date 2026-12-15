#' Ridge plot presets and better settings
#'
#' @param gradient Viridis palette: "A" to "H" (e.g. "magma", "viridis").
#' @param ... Passed to geom_density_ridges_gradient().
#' @returns A list of ggplot components to add with +.
#' @export
#' 
theme_ridgeline <- function(gradient = "viridis", ...) {
  list(
    ggridges::geom_density_ridges_gradient(...),
    ggplot2::scale_fill_viridis_c(option = option),
    ggplot2::theme_bw(),
    ggplot2::theme(
      panel.grid = ggplot2::element_blank(),
      panel.border = ggplot2::element_blank(),)
  )
}


    