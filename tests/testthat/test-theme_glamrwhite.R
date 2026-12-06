testthat::test_that("check if theme_glamrwhite is functioning", {

themew <- theme_glamrwhite(offwhite = FALSE, 
                             linewidth = 2, 
                             secondarycolor = "#0015ff"
)
  testthat::expect_true(ggplot2::is_theme(themew))

  testthat::expect_equal(themew$plot.title$colour, "#0015ff")
  testthat::expect_equal(themew$axis.ticks$linewidth, 2)
  testthat::expect_equal(themew$plot.background$fill, "#ffffff")
})
