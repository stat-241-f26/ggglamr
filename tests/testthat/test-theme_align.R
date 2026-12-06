testthat::test_that("check if theme_glamrblack is functioning", {

themea <- theme_align(alignment = "plot"
)
  testthat::expect_true(ggplot2::is_theme(themea))

  testthat::expect_equal(themea$plot.title.position, "plot")
})
