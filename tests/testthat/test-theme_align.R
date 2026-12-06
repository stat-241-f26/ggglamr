testthat::test_that("check if theme_align is functioning", {

themea <- theme_align(alignment = "plot"
)
  testthat::expect_true(ggplot2::is_theme(themea))

  testthat::expect_equal(themea$plot.title.position, "plot")
})

testthat::test_that("errors when theme_align should", {
  testthat::expect_error(theme_align(alignment = TRUE))
})
