# ghiblipals

`ghiblipals` brings curated, atmospheric color palettes sampled from iconic Studio Ghibli film scenes into R and `ggplot2`.

## Installation

```r
# install.packages("devtools")
devtools::install_github("Joycie221/ghiblipals")
```

## Quick Start

```r
library(ghiblipals)
library(ggplot2)

# Inspect available palettes
list_palettes()

# Preview swatches in the graphics window
display_palette("totoro_rain")

# Apply to a ggplot2 figure
ggplot(iris, aes(Sepal.Length, Sepal.Width, color = Species)) +
  geom_point(size = 3) +
  scale_color_ghibli("spirited_bathhouse") +
  theme_minimal()
```

## Design Choices
- **S3 Class (`ghibli_palette`)**: Storing palettes as classed character vectors with `print()` and `plot()` methods lets users treat palettes like standard character vectors while supporting rich console inspection and swatch previews.
- **Automatic Luminance Text Contrast**: `plot.ghibli_palette()` computes perceived luminance from RGB values so overlaid hex labels automatically switch between dark and light ink.

## AI Use Statement
- **Tools used:** Gemini (LLM assistant).
- **What it was used for:** Structuring `roxygen2` documentation tags, implementing luminance-based text contrast in `plot.ghibli_palette()`, and configuring `ggplot2::discrete_scale()` wrappers.
- **What I wrote and modified myself:** I conceived the package idea, selected all seven film scenes, sampled and curated every hex palette in Coolors, built the `ghibli_films` metadata dataset, tested all functions locally via `devtools::check()`, and finalized the package documentation and examples.
