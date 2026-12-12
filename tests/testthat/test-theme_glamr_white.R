testthat::test_that("check if theme_glamr_white is functioning", {

themew <- theme_glamr_white(offwhite = FALSE, 
                             linewidth = 2, 
                             secondary_color = "#0015ff"
)
  testthat::expect_true(ggplot2::is_theme(themew))

  testthat::expect_equal(themew$plot.title$colour, "#0015ff")
  testthat::expect_equal(themew$axis.ticks$linewidth, 2)
  testthat::expect_equal(themew$plot.background$fill, "#ffffff")
})

testthat::test_that("errors when theme_glamrwhite should", {
  testthat::expect_error(theme_glamr_white(offwhite = 123))
  testthat::expect_error(theme_glamr_white(linewidth = TRUE))
  testthat::expect_error(theme_glamr_white(secondary_color = FALSE))
})
