testthat::test_that("check if theme_typography is functioning", {

theme <- theme_typography(title_font_name = "Lora",
                          title_font_family = "Merriweather",
                          title_size = 16,
                          face_title = "bold",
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
  testthat::expect_error(theme_typography(title_font_family = 15))
  testthat::expect_error(theme_typography(title_font_name = FALSE))
  testthat::expect_error(theme_typography(axis_font_name = TRUE))
  testthat::expect_error(theme_typography(axis_font_family = 12))
  testthat::expect_error(theme_typography(title_size = "cat"))
  testthat::expect_error(theme_typography(subtitle_size = "dog"))
  testthat::expect_error(theme_typography(caption_size = "black"))
  testthat::expect_error(theme_typography(axis_size = TRUE))
  testthat::expect_error(theme_typography(axis_text_size = "orange"))
  testthat::expect_error(theme_typography(face_title = 123))
  testthat::expect_error(theme_typography(face_text = FALSE))
  testthat::expect_error(theme_typography(color = 0))
})
