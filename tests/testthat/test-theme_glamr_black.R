testthat::test_that("check if theme_glamr_black is functioning", {

themeb <- theme_glamr_black(grey = TRUE, 
                             linewidth = 2, 
                             secondary_color = "#0015ff"
)
  testthat::expect_true(ggplot2::is_theme(themeb))

  testthat::expect_equal(themeb$plot.title$colour, "#0015ff")
  testthat::expect_equal(themeb$axis.ticks$linewidth, 2)
  testthat::expect_equal(themeb$plot.background$fill, "#2B2D42")
})

testthat::test_that("errors when theme_glamrblack should", {
  testthat::expect_error(theme_glamr_black(grey = 123))
  testthat::expect_error(theme_glamr_black(linewidth = TRUE))
  testthat::expect_error(theme_glamr_black(secondary_color = FALSE))
})
