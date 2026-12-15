testthat::test_that("check if ridgeline_preset is functioning", {

test_that("check what happens when an input is wrong", {
  expect_error(ridgeline_preset(gradient = "pink"))
  expect_error(ridgeline_preset(mean = "hi"))
  expect_error(ridgeline_preset(median = "hello"))
})
})
