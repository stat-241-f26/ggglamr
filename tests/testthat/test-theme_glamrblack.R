testthat::test_that("check if theme_glamrblack is functioning", {

themeb <- theme_glamrblack(grey = TRUE, 
                             linewidth = 2, 
                             secondarycolor = "#0015ff"
)
  testthat::expect_true(ggplot2::is_theme(themeb))

  testthat::expect_equal(themeb$plot.title$colour, "#0015ff")
  testthat::expect_equal(themeb$axis.ticks$linewidth, 2)
  testthat::expect_equal(themeb$plot.background$fill, "#2B2D42")
})

testthat::test_that("errors when theme_glamrblack should", {
  testthat::expect_error(theme_glamrblack(grey = 123))
  testthat::expect_error(theme_glamrblack(linewidth = TRUE))
  testthat::expect_error(theme_glamrblack(secondarycolor = FALSE))
})
