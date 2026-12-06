## code to prepare `DATASET` dataset goes here
CDC <- utils::read.csv("data-raw/CDC23.csv")

USRegions <- utils::read.csv("data-raw/USregions.csv")

CDCUSREGIONS <- 
    dplyr::full_join(CDC, USRegions, by = c("LocationDesc" = "State")) |>
    dplyr::filter(Question == "Current cigarette smoking among adults") |>
    dplyr::filter(DataValueType == "Age-adjusted Prevalence") |>
    dplyr::select(YearStart, DataValue, LocationDesc, Region) |>
    dplyr::mutate(DataValue = as.numeric(DataValue)) |>
    dplyr::group_by(LocationDesc, YearStart, Region) |>
    dplyr::summarize(DataValue = mean(DataValue, na.rm = TRUE))


usethis::use_data(CDCUSREGIONS, overwrite = TRUE)
