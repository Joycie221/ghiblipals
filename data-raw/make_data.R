ghibli_palettes <- list(
  totoro_rain = c("#2E3532", "#5C6B5E", "#8B7E66", "#E3D9C6", "#C83E37"),
  spirited_bathhouse = c("#1D263B", "#4A2545", "#9E2A2B", "#E09F3E", "#FFF3B0"),
  mononoke_forest = c("#1B3022", "#395B44", "#728C69", "#C5C392", "#A63A3A"),
  howl_meadow = c("#2B4162", "#5C80BC", "#8FB996", "#E8D282", "#D96B43"),
  kiki_seaside = c("#1F3A52", "#4B7F9F", "#94C5CC", "#F2E2BA", "#C94A4A"),
  ponyo_ocean = c("#0B3954", "#087E8B", "#BFD7EA", "#FF5A5F", "#F4A261")
)

ghibli_films <- data.frame(
  palette = rep(names(ghibli_palettes), each = 5),
  film = rep(c(
    "My Neighbor Totoro",
    "Spirited Away",
    "Princess Mononoke",
    "Howl's Moving Castle",
    "Kiki's Delivery Service",
    "Ponyo"
  ), each = 5),
  year = rep(c(1988, 2001, 1997, 2004, 1989, 2008), each = 5),
  scene = rep(c(
    "Rainy Bus Stop",
    "Bathhouse at Night",
    "Cedar Forest Spirit",
    "Secret Flower Meadow",
    "Koriko Seaside",
    "Tsunami Waves"
  ), each = 5),
  hex = unlist(ghibli_palettes, use.names = FALSE),
  stringsAsFactors = FALSE
)

usethis::use_data(ghibli_palettes, ghibli_films, overwrite = TRUE)
