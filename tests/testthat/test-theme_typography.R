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

  testthat::expect_equal(theme$plot.subtitle$size, 14)
  testthat::expect_equal(theme$plot.caption$size, 12)
})

testthat::test_that("errors when theme_typography should", {
  testthat::expect_error(theme_typography(titlefontfamily = 15))
  testthat::expect_error(theme_typography(titlefontname = FALSE))
  testthat::expect_error(theme_typography(axisfontname = TRUE))
  testthat::expect_error(theme_typography(axisfontfamily = 12))
  testthat::expect_error(theme_typography(titlesize = "cat"))
  testthat::expect_error(theme_typography(subtitlesize = "dog"))
  testthat::expect_error(theme_typography(captionsize = "black"))
  testthat::expect_error(theme_typography(axissize = TRUE))
  testthat::expect_error(theme_typography(axistextsize = "orange"))
  testthat::expect_error(theme_typography(facetitle = 123))
  testthat::expect_error(theme_typography(facetext = FALSE))
  testthat::expect_error(theme_typography(color = 0))
})
