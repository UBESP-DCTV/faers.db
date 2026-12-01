test_that("path helpers ignore the _new suffix", {
  paths <- c("x/DEMO18Q1.txt", "x/DEMO18Q1_new.txt", "x/demo18q1_NEW.txt")

  expect_equal(name_from_path(paths), rep("demo", 3))
  expect_equal(period_from_path(paths), c("18Q1", "18Q1", "18q1"))
  expect_equal(year_from_path(paths), rep("18", 3))
  expect_equal(quarter_from_path(paths), rep("1", 3))
})
