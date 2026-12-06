#' CDC US Regions Dataset
#'
#' A joined data set made from the CDC's Chronic Disease Indicators data and a dataset with all U.S. states and their corresponding regions.
#'
#' @format A data frame with 275 rows and 4 columns:
#' \describe{
#'   \item{DataValue}{An integer that represents the average percentage of smoking for an entry.}
#'   \item{LocationDesc}{A character that represents a State or Territory of the United States.}
#'   \item{Region}{A character that represents a Region of the United States.}
#'   \item{YearStart}{An integer that represents a year of data collection.}
#' }
#' @source The CDC's Dataset can be found here: \url{https://https://data.cdc.gov/Chronic-Disease-Indicators/U-S-Chronic-Disease-Indicators/hksd-2xuw/about_data}
"CDCUSREGIONS"