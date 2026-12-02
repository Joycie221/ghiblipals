#' Curated Studio Ghibli Color Palettes
#'
#' A named list of hex color vectors sampled from iconic Studio Ghibli film scenes.
#'
#' @format A named list of 7 character vectors, each containing 5 hex color codes.
#' @source Sampled from theatrical film stills using Coolors.
"ghibli_palettes"

#' Studio Ghibli Palette Metadata Table
#'
#' A tidy reference table linking each palette in \code{ghibli_palettes} to its
#' film title, release year, scene inspiration, and individual hex codes.
#'
#' @format A data frame with 35 rows and 5 variables:
#' \describe{
#'   \item{palette}{Character palette identifier matching \code{ghibli_palettes}.}
#'   \item{film}{Official English title of the Studio Ghibli film.}
#'   \item{year}{Theatrical release year.}
#'   \item{scene}{Iconic scene sampled for the palette.}
#'   \item{hex}{Hexadecimal color string.}
#' }
#' @source Sampled from theatrical film stills using Coolors.
"ghibli_films"
