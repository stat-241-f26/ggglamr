#'Removes Gridlines and Sets Background To A Dark Grey Color
#'
#' Theme_glamr_black sets the plot background to a dark grey color, changes text color to offwhite, and removes gridlines.
#'
#' @returns A theme arguement.
#' @returns A theme arguement.
#' @param grey A logical vector. TRUE returns a plot with a "#2B2D42" colored background, FALSE returns a plot with a "#000000" colored background. Default is TRUE.
#' @param linewidth A numeric vector larger than 0 that changes the size of tick marks and axis lines. Default is 1.
#' @param secondary_color A character vector that corresponds to a color. Default is "#fefef8".
#' @param ... Additional arguements passed to theme().
#' @export
#'
#' @examples
#' # default behaviour
#' glamrblack <- CDCUSREGIONS |> 
#' dplyr::filter(!LocationDesc %in% c("Kentucky", "Pennsylvania")) |>
#'  dplyr::filter(YearStart == "2023") |>
#'  ggplot2::ggplot(ggplot2::aes(
#'    x = stats::reorder(LocationDesc, DataValue), 
#'    y = DataValue, 
#'    fill = stats::reorder(LocationDesc, DataValue)
#'  )) + 
#'  ggplot2::geom_col(color = "#fefef8") +
#'  ggplot2::scale_y_continuous(breaks = seq(0, 30, by = 1), 
#'                              expand = ggplot2::expansion(mult = c(0, 0.05))) +
#'  ggplot2::labs(
#'    x = "State or Territory", 
#'    y = "Percentage Prevalence of Smoking", 
#'    title = "Percentage Prevalence of Smoking in The US in 2023",
#'    subtitle = "Data Was Collected By The Center For Disease Control",
#'    caption = "Every State And Territory Except For Kentucky and Pennsylvania is Represented."
#'  ) +
#'   theme_glamr_black() +
#'  ggplot2::theme(
#'    plot.title = ggplot2::element_text(size = 12), 
#'    plot.subtitle = ggplot2::element_text(size = 10), 
#'    plot.caption = ggplot2::element_text(size = 8),
#'    legend.position = "none",
#'    axis.title = ggplot2::element_text(size = 10),
#'    axis.text.x = ggplot2::element_text(size = 8, angle = 45, hjust = 1),
#'   axis.text.y = ggplot2::element_text(size = 8)
#'  )
#' 
#' print(glamrblack)
#' 
#' # a plot without theme_glamrblack
#' defaultggplot <- CDCUSREGIONS |> 
#'  dplyr::filter(YearStart == "2023") |>
#' dplyr::filter(!LocationDesc %in% c("Kentucky", "Pennsylvania")) |>
#'  ggplot2::ggplot(ggplot2::aes(
#'    x = stats::reorder(LocationDesc, DataValue), 
#'    y = DataValue, 
#'    fill = stats::reorder(LocationDesc, DataValue)
#'  )) + 
#'  ggplot2::geom_col(color = "black") +
#'  ggplot2::scale_y_continuous(breaks = seq(0, 30, by = 1), 
#'                              expand = ggplot2::expansion(mult = c(0, 0.05))) +
#'  ggplot2::labs(
#'    x = "State or Territory", 
#'    y = "Percentage Prevalence of Smoking", 
#'    title = "Percentage Prevalence of Smoking in The US in 2023",
#'    subtitle = "Data Was Collected By The Center For Disease Control",
#'    caption = "Every State And Territory Except For Kentucky and Pennsylvania is Represented."
#'  ) + 
#' ggplot2::theme_classic() +
#'  ggplot2::theme(
#'    plot.title = ggplot2::element_text(size = 12), 
#'    plot.subtitle = ggplot2::element_text(size = 10), 
#'    plot.caption = ggplot2::element_text(size = 8),
#'    legend.position = "none",
#'    axis.title = ggplot2::element_text(size = 10),
#'    axis.text.x = ggplot2::element_text(size = 8, color = "black", angle = 45, hjust = 1),
#'   axis.text.y = ggplot2::element_text(size = 8, color = "black")
#'  )
#' 
#'  print(defaultggplot)


theme_glamr_black <- function(grey = TRUE, 
                             linewidth = 1, 
                             secondary_color = "#fefef8", 
                            ...) {
  
  
  if(!is.character(secondary_color))
  {stop("Error: Secondary color has to be a character vector corresponding to color.")}

  if(!is.logical(grey))
  {stop("Error: grey has to be a logical vector.")}

  if(!is.numeric(linewidth) |
     is.na(linewidth) |
     linewidth < 0) 
    {stop("Error: Linewidth has to be a digit greater than 0.")}
  
  if(grey) {
    fill_back = "#2B2D42"
  } else {
    fill_back = "#000000"
  }
  



  ggplot2::theme(
    panel.grid = ggplot2::element_blank(),
    panel.border = ggplot2::element_blank(),
    axis.line = ggplot2::element_line(linewidth = linewidth, color = secondary_color),
    plot.background = ggplot2::element_rect(fill = fill_back, color = NA),
    panel.background = ggplot2::element_rect(fill = fill_back, color = NA),
    axis.ticks = ggplot2::element_line(color = secondary_color, linewidth = linewidth),
    plot.title = ggplot2::element_text(color = secondary_color), 
    plot.subtitle = ggplot2::element_text(color = secondary_color), 
    plot.caption = ggplot2::element_text(color = secondary_color),
    axis.title = ggplot2::element_text(color = secondary_color),
    axis.text.x = ggplot2::element_text(color = secondary_color),
    axis.text.y = ggplot2::element_text(color = secondary_color)
  ) +
    ggplot2::theme(...)
}
