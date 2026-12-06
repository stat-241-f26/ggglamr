testthat::test_that("check if theme_typography is functioning", {

theme <- theme_typography(titlefontname = "Lora",
                          titlefontfamily = "Merriweather",
                          titlesize = 16,
                          facetitle = "bold",
                          color = "Steelblue"
)
  testthat::expect_true(ggplot2::is_theme(theme))

  testthat::expect_equal(theme$plot.title$family, "Merriweather")
  testthat::expect_equal(theme$plot.title$size, 16)
  testthat::expect_equal(theme$plot.title$colour , "Steelblue")
  testthat::expect_equal(theme$plot.title$face , "bold")

  testthat::expect_equal(theme$plot.subtitle$size = 14)
  testthat::expect_equal(theme$plot.caption$size = 12)
})
