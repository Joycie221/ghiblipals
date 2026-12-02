test_that("ghibli_palette returns valid S3 object and hex codes", {
  pal <- ghibli_palette("totoro_rain")
  expect_s3_class(pal, "ghibli_palette")
  expect_length(pal, 5)
  expect_true(all(grepl("^#[0-9A-Fa-f]{6}$", pal)))
})

test_that("continuous interpolation scales smoothly", {
  pal <- ghibli_palette("porco_rosso_plane", n = 10, type = "continuous")
  expect_length(pal, 10)
  expect_equal(attr(pal, "type"), "continuous")
})

test_that("invalid inputs throw informative errors", {
  expect_error(ghibli_palette("not_a_movie"), "not found")
  expect_error(ghibli_palette("totoro_rain", n = 99, type = "discrete"), "exceeds")
})
