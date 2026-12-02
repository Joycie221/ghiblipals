ghibli_palettes <- list(
  totoro_rain = c("#557D5A", "#EB767D", "#326777", "#080B10", "#9E9D81"),
  spirited_bathhouse = c("#399CCB", "#FAF7C6", "#785B40", "#D46769", "#81AC93"),
  mononoke_forest = c("#0F5187", "#0F1014", "#AAC82B", "#97AA3E", "#396C21"),
  howl_secret_garden = c("#5D5074", "#1B7189", "#F276BD", "#B2C933", "#EBDC0D"),
  kiki_seaside = c("#DF7488", "#C8DCD5", "#00CDE4", "#D3CBA4", "#2AA27F"),
  ponyo_ocean = c("#2C88B8", "#C4AE8D", "#E35966", "#327774", "#89B35C"),
  porco_rosso_plane = c("#8D91B8", "#F1F5C3", "#DAB53E", "#507031", "#C63727")
)

n_colors <- lengths(ghibli_palettes)

ghibli_films <- data.frame(
  palette = rep(names(ghibli_palettes), times = n_colors),
  film = rep(c(
    "My Neighbor Totoro",
    "Spirited Away",
    "Princess Mononoke",
    "Howl's Moving Castle",
    "Kiki's Delivery Service",
    "Ponyo",
    "Porco Rosso"
  ), times = n_colors),
  year = rep(c(1988, 2001, 1997, 2004, 1989, 2008, 1992), times = n_colors),
  scene = rep(c(
    "Rainy Bus Stop",
    "Bathhouse",
    "Forest",
    "Secret Flower Meadow",
    "Koriko Seaside",
    "Tsunami Waves",
    "Savoia S.21 Seaplane"
  ), times = n_colors),
  hex = unlist(ghibli_palettes, use.names = FALSE),
  stringsAsFactors = FALSE
)

usethis::use_data(ghibli_palettes, ghibli_films, overwrite = TRUE)
