#' Display a Studio Ghibli Palette Visually
#'
#' Convenience wrapper that constructs a \code{ghibli_palette} and plots its
#' color swatches with hex labels.
#'
#' @param name Character string naming the palette.
#' @param n Optional integer number of colors.
#' @param type Either \code{"discrete"} or \code{"continuous"}.
#'
#' @return Invisibly returns the \code{ghibli_palette} object.
#' @export
#'
#' @examples
#' display_palette("howl_secret_garden")
#' display_palette("ponyo_ocean", n = 8, type = "continuous")
display_palette <- function(name, n, type = c("discrete", "continuous")) {
  pal <- ghibli_palette(name = name, n = n, type = type)
  plot(pal)
  invisible(pal)
}

#' Studio Ghibli Color Scale for ggplot2
#'
#' Applies a curated Studio Ghibli palette to the \code{colour} / \code{color}
#' aesthetic in \code{ggplot2}.
#'
#' @param name Character string naming the palette.
#' @param discrete Logical; if \code{TRUE} (default), uses discrete colors.
#'   If \code{FALSE}, creates a continuous gradient scale.
#' @param reverse Logical; if \code{TRUE}, reverses the palette order.
#' @param ... Additional arguments passed to \code{\link[ggplot2]{discrete_scale}}
#'   or \code{\link[ggplot2]{scale_color_gradientn}}.
#'
#' @return A \code{ggplot2} scale object.
#' @export
#'
#' @examples
#' library(ggplot2)
#' ggplot(iris, aes(Sepal.Length, Sepal.Width, color = Species)) +
#'   geom_point(size = 3) +
#'   scale_color_ghibli("totoro_rain") +
#'   theme_minimal()
scale_color_ghibli <- function(name, discrete = TRUE, reverse = FALSE, ...) {
  pal_type <- if (discrete) "discrete" else "continuous"
  pal <- as.character(ghibli_palette(name = name, type = pal_type))
  if (reverse) pal <- rev(pal)

  if (discrete) {
    ggplot2::discrete_scale(
      aesthetics = "colour",
      palette = function(n) {
        if (n > length(pal)) {
          grDevices::colorRampPalette(pal)(n)
        } else {
          pal[seq_len(n)]
        }
      },
      ...
    )
  } else {
    ggplot2::scale_color_gradientn(colours = pal, ...)
  }
}

#' Studio Ghibli Fill Scale for ggplot2
#'
#' Applies a curated Studio Ghibli palette to the \code{fill} aesthetic in
#' \code{ggplot2}.
#'
#' @inheritParams scale_color_ghibli
#'
#' @return A \code{ggplot2} scale object.
#' @export
#'
#' @examples
#' library(ggplot2)
#' ggplot(mtcars, aes(factor(cyl), fill = factor(cyl))) +
#'   geom_bar() +
#'   scale_fill_ghibli("mononoke_forest") +
#'   theme_minimal()
scale_fill_ghibli <- function(name, discrete = TRUE, reverse = FALSE, ...) {
  pal_type <- if (discrete) "discrete" else "continuous"
  pal <- as.character(ghibli_palette(name = name, type = pal_type))
  if (reverse) pal <- rev(pal)

  if (discrete) {
    ggplot2::discrete_scale(
      aesthetics = "fill",
      palette = function(n) {
        if (n > length(pal)) {
          grDevices::colorRampPalette(pal)(n)
        } else {
          pal[seq_len(n)]
        }
      },
      ...
    )
  } else {
    ggplot2::scale_fill_gradientn(colours = pal, ...)
  }
}
