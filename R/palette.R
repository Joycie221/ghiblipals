#' Generate a Studio Ghibli Color Palette
#'
#' Constructs an S3 \code{ghibli_palette} object from a curated Studio Ghibli
#' film scene, supporting both discrete sub-sampling and continuous color
#' interpolation.
#'
#' @param name Character string naming the palette (see \code{\link{list_palettes}}).
#' @param n Integer number of colors desired. Defaults to all colors in the palette.
#' @param type Either \code{"discrete"} or \code{"continuous"}.
#'
#' @return An object of S3 class \code{"ghibli_palette"} (a character vector of
#'   hex color codes with \code{name} and \code{type} attributes).
#' @export
#'
#' @examples
#' pal <- ghibli_palette("totoro_rain")
#' print(pal)
#'
#' # Continuous gradient with 12 interpolated shades
#' grad <- ghibli_palette("spirited_bathhouse", n = 12, type = "continuous")
#' plot(grad)
ghibli_palette <- function(name, n, type = c("discrete", "continuous")) {
  type <- match.arg(type)

  pal <- ghiblipals::ghibli_palettes[[name]]
  if (is.null(pal)) {
    stop(
      sprintf("Palette '%s' not found. Run list_palettes() to see valid options.", name),
      call. = FALSE
    )
  }

  if (missing(n)) {
    n <- length(pal)
  }

  if (!is.numeric(n) || length(n) != 1 || n < 1 || n != as.integer(n)) {
    stop("'n' must be a single positive integer.", call. = FALSE)
  }

  if (type == "discrete" && n > length(pal)) {
    stop(
      sprintf(
        "Number of requested colors (%d) exceeds discrete palette length (%d). Use type = 'continuous' to interpolate.",
        n, length(pal)
      ),
      call. = FALSE
    )
  }

  out <- switch(
    type,
    continuous = grDevices::colorRampPalette(pal)(n),
    discrete = pal[seq_len(n)]
  )

  structure(
    out,
    class = "ghibli_palette",
    name = name,
    type = type
  )
}

#' List Available Studio Ghibli Palettes
#'
#' Returns the names of all curated palettes available in \code{ghiblipals}.
#'
#' @return A character vector of palette names.
#' @export
#'
#' @examples
#' list_palettes()
list_palettes <- function() {
  names(ghiblipals::ghibli_palettes)
}

#' Print Method for ghibli_palette Objects
#'
#' Displays palette metadata and hex codes cleanly in the R console.
#'
#' @param x An object of class \code{"ghibli_palette"}.
#' @param ... Additional arguments passed to or from other methods.
#'
#' @return Invisibly returns \code{x}.
#' @export
print.ghibli_palette <- function(x, ...) {
  cat(
    sprintf(
      "<ghibli_palette: %s | %s | %d colors>\n",
      attr(x, "name"),
      attr(x, "type"),
      length(x)
    )
  )
  cat(" ", paste(unclass(x), collapse = "  "), "\n")
  invisible(x)
}

#' Plot Method for ghibli_palette Objects
#'
#' Renders color swatches with overlaid hex code labels in the active graphics device.
#'
#' @param x An object of class \code{"ghibli_palette"}.
#' @param ... Additional graphical parameters (unused).
#'
#' @return Invisibly returns \code{x}.
#' @export
plot.ghibli_palette <- function(x, ...) {
  n <- length(x)
  old_par <- graphics::par(mar = c(1, 1, 2.5, 1))
  on.exit(graphics::par(old_par))

  graphics::plot(
    0, 0,
    type = "n",
    xlim = c(0, n),
    ylim = c(0, 1),
    axes = FALSE,
    xlab = "",
    ylab = "",
    main = sprintf("Palette: %s (%s)", attr(x, "name"), attr(x, "type"))
  )

  graphics::rect(
    xleft = seq(0, n - 1),
    ybottom = 0,
    xright = seq(1, n),
    ytop = 1,
    col = x,
    border = NA
  )

  # Choose readable label contrast using perceived luminance
  rgb_vals <- grDevices::col2rgb(x)
  luminance <- (0.299 * rgb_vals[1, ] + 0.587 * rgb_vals[2, ] + 0.114 * rgb_vals[3, ]) / 255
  text_cols <- ifelse(luminance > 0.55, "#1A1A1A", "#FFFFFF")

  graphics::text(
    x = seq(0.5, n - 0.5),
    y = 0.5,
    labels = unclass(x),
    col = text_cols,
    cex = if (n > 8) 0.65 else 0.9,
    font = 2
  )

  invisible(x)
}
