#'Quickly Make Plot Fonts Easy to Read and Aesthetically Pleasing
#'
#'Theme_typography changes text font, face, size, and color for a plot. It imports google fonts and can change font for both titles and other plot text seperately. Font face for the plot's titles and plot text can both be seperately changed as well. Text size for the plot can be changed in relation to the plot's title size. Color for the entire plot's text is easily changed through the color arguement.
#' 
#' @returns A theme arguement.
#' 
#' @param title_font_name A character vector that corresponds to a google font name. Default is Lora.
#' @param title_font_family A character vector that corresponds to a google font family. Default is Lora.
#' @param axis_font_name A character vector that corresponds to a google font name. Default is Merriweather.
#' @param axis_font_family A character vector that corresponds to a google font family. Default is Merriweather.
#' @param title_size A numeric vector of any length greater than zero. Default is 12.
#' @param subtitle_size A numeric vector of any length greater than zero. Default is 2 less than title size.
#' @param caption_size A numeric vector of any length greater than zero. Default is 4 less than title size.
#' @param axis_size A numeric vector of any length greater than zero. Default is 2 less than title size.
#' @param axis_text_size A numeric vector of any length greater than zero. Default is 4 less than title size.
#' @param face_title A character vector that changes the text style of title, caption, and subtitle. Accepts ggplot face arguements: plain, italic, bold, bold.italic. Default is plain.
#' @param face_text A character vector that changes the text style of axis titles and text. Accepts ggplot face arguements: plain, italic, bold, bold.italic. Default is plain.
#' @param color A character vector with a length of one. Element represents the color of the plot's text. Default is "#2B2D42".
#' @param ... Additional arguements passed to theme().
#' 
#' @export
#'
#' @examples
#' # default behaviour
#' typography <- CDCUSREGIONS |> 
#' dplyr::filter(LocationDesc == "Texas") |>
#'  ggplot2::ggplot(ggplot2::aes(
#'    x = YearStart, 
#'    y = DataValue, 
#'    fill = "Steelblue"
#'  )) + 
#'  ggplot2::geom_point(shape = 21, size = 2, color = "black", fill = "Steelblue") +
#'  ggplot2::geom_smooth(color = "Steelblue", method = "loess", span = 1.5, se = FALSE) +
#'  ggplot2::geom_text(ggplot2::aes(x = YearStart, y = DataValue, label = round(DataValue, 1)), 
#'                                  vjust = -0.8, hjust = 0.5, family = "Lora") +
#'  ggplot2::scale_y_continuous(breaks = seq(0, 30, by = .5), 
#'                              expand = ggplot2::expansion(mult = c(0, 0.05))) +
#'  ggplot2::labs(
#'    x = "Year", 
#'    y = "Percentage Prevalence of Smoking", 
#'    title = "Percentage Prevalence of Smoking in Oregon from 2019 to 2023",
#'    subtitle = "Data Was Collected By The Center For Disease Control"
#'  ) +
#'  ggplot2::theme(
#'    legend.position = "none",
#'    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1)) +
#'    theme_typography()
#'  
#' 
#' print(typography)
#' 
#' # a plot without theme_typography
#' notypography <- CDCUSREGIONS |> 
#' dplyr::filter(LocationDesc == "Texas") |>
#'  ggplot2::ggplot(ggplot2::aes(
#'    x = YearStart, 
#'    y = DataValue, 
#'    fill = "Steelblue"
#'  )) + 
#'  ggplot2::geom_point(shape = 21, size = 2, color = "black", fill = "Steelblue") +
#'  ggplot2::geom_smooth(color = "Steelblue", method = "loess", span = 1.5, se = FALSE) +
#'  ggplot2::geom_text(ggplot2::aes(x = YearStart, y = DataValue, label = round(DataValue, 1)), 
#'                                  vjust = -0.8, hjust = 0.5) +
#'  ggplot2::scale_y_continuous(breaks = seq(0, 30, by = .5), 
#'                              expand = ggplot2::expansion(mult = c(0, 0.05))) +
#'  ggplot2::labs(
#'    x = "Year", 
#'    y = "Percentage Prevalence of Smoking", 
#'    title = "Percentage Prevalence of Smoking in Oregon from 2019 to 2023",
#'    subtitle = "Data Was Collected By The Center For Disease Control"
#'  ) +
#'  ggplot2::theme(
#'    legend.position = "none",
#'    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1))
#' 
#'  print(notypography)
#' 
#' # supply different font sizes, color, and font
#' typography2 <- CDCUSREGIONS |> 
#' dplyr::filter(LocationDesc == "Texas") |>
#'  ggplot2::ggplot(ggplot2::aes(
#'    x = YearStart, 
#'    y = DataValue, 
#'    fill = "Steelblue"
#'  )) + 
#'  ggplot2::geom_point(shape = 21, size = 2, color = "black", fill = "Steelblue") +
#'  ggplot2::geom_smooth(color = "Steelblue", method = "loess", span = 1.5, se = FALSE) +
#'  ggplot2::geom_text(ggplot2::aes(x = YearStart, 
#'                                  y = DataValue, 
#'                                  label = round(DataValue, 1)), 
#'                                  vjust = -0.8, 
#'                                  hjust = 0.5, 
#'                                  family = "playfair", 
#'                                  color = "Steelblue") +
#'  ggplot2::scale_y_continuous(breaks = seq(0, 30, by = .5), 
#'                              expand = ggplot2::expansion(mult = c(0, 0.05))) +
#'  ggplot2::labs(
#'    x = "Year", 
#'    y = "Percentage Prevalence of Smoking", 
#'    title = "Percentage Prevalence of Smoking in Oregon from 2019 to 2023",
#'    subtitle = "Data Was Collected By The Center For Disease Control"
#'  ) +
#'  ggplot2::theme(
#'    legend.position = "none",
#'    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1)) +
#'    theme_typography(title_font_name = "Playfair Display", 
#'                     title_font_family = "playfair", 
#'                     title_size = 16, 
#'                     color = "Steelblue", 
#'                     face_title = "bold.italic")
#'  
#' 
#' print(typography2)

theme_typography <- function(title_font_name = "Lora", 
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
                                  ...) {
  
  if(!requireNamespace("jsonlite", quietly = TRUE) || 
    !requireNamespace("curl", quietly = TRUE))
  {stop("Error: Packages 'jsonlite' and curl' are required to download google fonts.")}
  
  if(!is.numeric(title_size) |
     is.na(title_size) |
     title_size < 0) 
    {stop("Error: Title Size has to be a digit greater than 0.")}
  
  if(!is.numeric(subtitle_size) |
     is.na(subtitle_size) |
     subtitle_size < 0) 
    {stop("Error: Subtitle Size has to be a digit greater than 0.")}
  
  if(!is.numeric(caption_size) |
     is.na(caption_size) |
     caption_size < 0) 
    {stop("Error: Caption Size has to be a digit greater than 0.")}
  
  if(!is.numeric(axis_size) |
     is.na(axis_size) |
     axis_size < 0) 
    {stop("Error: Axis Title Size has to be a digit greater than 0.")}
  
  if(!is.numeric(axis_text_size) |
     is.na(axis_text_size) |
     axis_text_size < 0) 
    {stop("Error: Axis Text Size has to be a digit greater than 0.")}
  
  if(!is.character(title_font_name))
    {stop("Error: Title Font Name has to be a character vector corresponding to a google font name.")}
  
  if(!is.character(title_font_family))
    {stop("Error: title Font Family has to be a character vector corresponding to a google font family.")}
  
  if(!is.character(axis_font_name))
    {stop("Error: Axis Font Name has to be a character vector corresponding to a google font name.")}
  
  if(!is.character(axis_font_family))
    {stop("Error: Axis Font Family has to be a character vector corresponding to a google font family.")}
  
  validface <- c("plain", "bold", "italic", "bold.italic")

  if(!is.character(face_title) |
      (!face_title %in% validface)) 
    {stop("Error: Invalid font face. Please choose 'plain', 'bold', 'italic', or 'bold.italic'.")}
  
  if(!is.character(face_text) |
      (!face_text %in% validface)) 
    {stop("Error: Invalid font face. Please choose 'plain', 'bold', 'italic', or 'bold.italic'.")}
  
  if(!is.character(color))
  {stop("Error: color has to be a character vector corresponding to color.")}


  sysfonts::font_add_google(name = title_font_name, family = title_font_family)

  sysfonts::font_add_google(name = axis_font_name, family = axis_font_family)

  showtext::showtext_auto()

  ggplot2::theme(
    plot.title = ggplot2::element_text(family = title_font_family,
                                       size = title_size,
                                       face = face_title,
                                       color = color),
    plot.caption = ggplot2::element_text(family = title_font_family,
                                       size = caption_size,
                                       face = face_text,
                                       color = color),
    plot.subtitle = ggplot2::element_text(family = title_font_family,
                                       size = subtitle_size,
                                       face = face_text,
                                       color = color),
    axis.title = ggplot2::element_text(family = axis_font_family,
                                       size = axis_size,
                                       face = face_text,
                                       color = color),
    axis.text = ggplot2::element_text(family = axis_font_family,
                                       size = axis_text_size,
                                       face = face_text,
                                       color = color),
    ...
  )
}
