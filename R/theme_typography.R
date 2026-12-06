#'Quickly Make Plot Fonts Easy to Read and Aesthetically Pleasing
#'
#'
#' @returns A theme arguement.
#' 
#' @param titlefontname a character vector that corresponds to a google font name. Default is Lora.
#' @param titlefontfamily a character vector that corresponds to a google font family. Default is Lora.
#' @param axisfontname a character vector that corresponds to a google font name. Default is Merriweather.
#' @param axisfontfamily a character vector that corresponds to a google font family. Default is Merriweather.
#' @param titlesize a numeric vector of any length greater than zero. Default is 12.
#' @param subtitlesize a numeric vector of any length greater than zero. Default is 2 less than title size.
#' @param captionsize a numeric vector of any length greater than zero. Default is 4 less than title size.
#' @param axissize a numeric vector of any length greater than zero. Default is 2 less than title size.
#' @param axistextsize a numeric vector of any length greater than zero. Default is 4 less than title size.
#' @param facetitle a character vector that changes the text style of title, caption, and subtitle. Accepts ggplot face arguements: plain, italic, bold, bold.italic. Default is plain.
#' @param facetext a character vector that changes the text style of axis titles and text. Accepts ggplot face arguements: plain, italic, bold, bold.italic. Default is plain.
#' @param color a character vector with a length of one. Element represents the color of the plot's text. Default is "#2B2D42".
#' @param ... Additional arguements passed to theme().
#' 
#' @export
#'
#' @examples
#' # default behaviour
#' typography <- CDCUSREGIONS |> 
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
#'  ggplot2::theme(
#'    legend.position = "none",
#'    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1)
#'  )
#' 
#'  print(notypography)
#' 
#' # supply different font sizes, color, and font
#' 
#' typography2 <- CDCUSREGIONS |> 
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
#'  ggplot2::theme(
#'    legend.position = "none",
#'    axis.text.x = ggplot2::element_text(angle = 45, hjust = 1)) +
#'    theme_typography(titlefontname = "Playfair Display", 
#'                     titlefontfamily = "playfair", 
#'                     titlesize = 16, 
#'                     color = "Steelblue", 
#'                     facetitle = "bold.italic")
#'  
#' 
#' print(typography2)

theme_typography <- function(titlefontname = "Lora", 
                            titlefontfamily = "Lora", 
                            axisfontname = "Merriweather", 
                            axisfontfamily = "Merriweather",
                            titlesize = 12,
                            subtitlesize = titlesize - 2,
                            captionsize = titlesize - 4,
                            axissize = titlesize - 2,
                            axistextsize = titlesize - 4,
                            facetitle = "plain",
                            facetext = "plain",
                            color = "#2B2D42",
                                  ...) {
  
  if(!requireNamespace("jsonlite", quietly = TRUE) || 
    !requireNamespace("curl", quietly = TRUE))
  {stop("Error: Packages 'jsonlite' and curl' are required to download google fonts.")}
  
  if(!is.numeric(titlesize) |
     is.na(titlesize) |
     titlesize < 0) 
    {stop("Error: Title Size has to be a digit greater than 0.")}
  
  if(!is.numeric(subtitlesize) |
     is.na(subtitlesize) |
     subtitlesize < 0) 
    {stop("Error: Subtitle Size has to be a digit greater than 0.")}
  
  if(!is.numeric(captionsize) |
     is.na(captionsize) |
     captionsize < 0) 
    {stop("Error: Caption Size has to be a digit greater than 0.")}
  
  if(!is.numeric(axissize) |
     is.na(axissize) |
     axissize < 0) 
    {stop("Error: Axis Title Size has to be a digit greater than 0.")}
  
  if(!is.numeric(axistextsize) |
     is.na(axistextsize) |
     axistextsize < 0) 
    {stop("Error: Axis Text Size has to be a digit greater than 0.")}
  
  if(!is.character(titlefontname))
    {stop("Error: Title Font Name has to be a character vector corresponding to a google font name.")}
  
  if(!is.character(titlefontfamily))
    {stop("Error: title Font Family has to be a character vector corresponding to a google font family.")}
  
  if(!is.character(axisfontname))
    {stop("Error: Axis Font Name has to be a character vector corresponding to a google font name.")}
  
  if(!is.character(axisfontfamily))
    {stop("Error: Axis Font Family has to be a character vector corresponding to a google font family.")}
  
  validface <- c("plain", "bold", "italic", "bold.italic")

  if(!is.character(facetitle) |
      (!facetitle %in% validface)) 
    {stop("Error: Invalid font face. Please choose 'plain', 'bold', 'italic', or 'bold.italic'.")}
  
  if(!is.character(facetext) |
      (!facetext %in% validface)) 
    {stop("Error: Invalid font face. Please choose 'plain', 'bold', 'italic', or 'bold.italic'.")}
  
  if(!is.character(color))
  {stop("Error: color has to be a character vector corresponding to color.")}


  sysfonts::font_add_google(name = titlefontname, family = titlefontfamily)

  sysfonts::font_add_google(name = axisfontname, family = axisfontfamily)

  showtext::showtext_auto()

  ggplot2::theme(
    plot.title = ggplot2::element_text(family = titlefontfamily,
                                       size = titlesize,
                                       face = facetitle,
                                       color = color),
    plot.caption = ggplot2::element_text(family = titlefontfamily,
                                       size = captionsize,
                                       face = facetext,
                                       color = color),
    plot.subtitle = ggplot2::element_text(family = titlefontfamily,
                                       size = subtitlesize,
                                       face = facetext,
                                       color = color),
    axis.title = ggplot2::element_text(family = axisfontfamily,
                                       size = axissize,
                                       face = facetext,
                                       color = color),
    axis.text = ggplot2::element_text(family = axisfontfamily,
                                       size = axistextsize,
                                       face = facetext,
                                       color = color),
    ...
  )
}
