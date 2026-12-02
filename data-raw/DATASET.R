## code to prepare `DATASET` dataset goes here
CDC <- utils::read.csv("data-raw/CDC2.csv")

USRegions <- utils::read.csv("data-raw/USregions.csv")

CDCUSREGIONS <- 
    dplyr::full_join(CDC, USRegions, by = c("LocationDesc" = "State")) |>
    dplyr::filter(YearStart == 2016) |>
    dplyr::filter(Question == "Current smoking among adults aged >= 18 years") |>
    dplyr::filter(DataValueType == "Age-adjusted Prevalence") |>
    dplyr::select(DataValueType, YearStart, DataValue, LocationDesc, Region)


usethis::use_data(CDCUSREGIONS, overwrite = TRUE)
