# Día 16 - Causation
# #30DayChartChallenge
# Serie temporal interrumpida: jugadores de Tomb Raider en Steam alrededor del estreno de la película de 2018

# Paquetes ----------------------------------------------------------------
library(tidyverse)
library(ggtext)
library(glue)
library(ragg)
library(tidytuesdayR)

carpeta <- file.path("2026", "16-causation")

# Colores y tipografía ----------------------------------------------------
# Paul Tol high contrast (khroma), apta para daltonismo
contraste <- as.character(khroma::colour("high contrast")(3))
colores <- c(
  "Tomb Raider (2013)" = contraste[3],
  "Rise of the Tomb Raider" = contraste[1]
)
fondo <- "#FBF8F2"
tinta <- "#22201D"
suave <- "#857D72"
rejilla <- "#ECE6DC"
pelicula <- contraste[2]

systemfonts::clear_registry()
systemfonts::register_font(
  "Titulo",
  plain = file.path(carpeta, "fuentes", "FjallaOne-Regular.ttf")
)
systemfonts::register_font(
  "Texto",
  plain = file.path(carpeta, "fuentes", "EncodeSansCondensed-Regular.ttf"),
  bold = file.path(carpeta, "fuentes", "EncodeSansCondensed-Bold.ttf")
)

# Datos -------------------------------------------------------------------
# Fuente: Video Games and Sliced vía TidyTuesday (2021-03-16), media mensual de jugadores en Steam
juegos <- tidytuesdayR::tt_load("2021-03-16")$games

tomb <- juegos |>
  filter(gamename %in% c("Tomb Raider", "Rise of the Tomb Raider")) |>
  mutate(
    fecha = my(paste(month, year)),
    juego = if_else(gamename == "Tomb Raider", "Tomb Raider (2013)", gamename)
  ) |>
  filter(between(fecha, ymd("2017-01-01"), ymd("2019-12-01"))) |>
  select(juego, fecha, jugadores = avg)

stopifnot(nrow(tomb) == 72)

estreno <- ymd("2018-03-01") # Tomb Raider, con Alicia Vikander, se estrenó en marzo de 2018

# Subida mensual de Tomb Raider (2013) en el mes del estreno y en junio, sin película
tr <- tomb |>
  filter(juego == "Tomb Raider (2013)") |>
  arrange(fecha) |>
  mutate(subida = jugadores / lag(jugadores) - 1)
subida_estreno <- tr |> filter(fecha == estreno)
subida_junio <- tr |> filter(fecha == ymd("2018-06-01"))
porcentaje <- function(x) paste0("+", round(x * 100), " %")

# Textos ------------------------------------------------------------------
titulo <- "Tomb Raider en Steam y su película"
subtitulo <- "Media mensual de jugadores simultáneos en Steam, de 2017 a 2019."
nota <- "Datos Video Games and Sliced vía TidyTuesday · #30DayChartChallenge Día 16 Causation · Linda Cabrera Orellana"
texto_estreno <- glue(
  "**Estreno de la película**<br>marzo de 2018<br>",
  "Tomb Raider (2013) sube un **{porcentaje(subida_estreno$subida)}**"
)
texto_junio <- glue(
  "**Junio de 2018, sin película**<br>",
  "sube un **{porcentaje(subida_junio$subida)}**"
)

# Gráfico -----------------------------------------------------------------
grafico <- ggplot(tomb, aes(fecha, jugadores, colour = juego)) +
  annotate(
    "rect",
    xmin = estreno - days(15),
    xmax = estreno + days(15),
    ymin = -Inf,
    ymax = Inf,
    fill = pelicula,
    alpha = 0.25
  ) +
  geom_line(linewidth = 1.1) +
  geom_point(
    data = filter(tomb, fecha %in% c(estreno, ymd("2018-06-01"))),
    size = 3
  ) +
  geom_richtext(
    aes(x = estreno - days(25), y = 3150, label = texto_estreno),
    inherit.aes = FALSE,
    family = "Texto",
    size = 4.2,
    colour = tinta,
    hjust = 1,
    vjust = 1,
    fill = NA,
    label.colour = NA,
    lineheight = 1.25
  ) +
  geom_richtext(
    aes(x = ymd("2018-06-01") + days(20), y = 3150, label = texto_junio),
    inherit.aes = FALSE,
    family = "Texto",
    size = 4.2,
    colour = tinta,
    hjust = 0,
    vjust = 1,
    fill = NA,
    label.colour = NA,
    lineheight = 1.25
  ) +
  annotate(
    "segment",
    x = ymd("2018-06-01"),
    xend = ymd("2018-06-01"),
    y = 2100,
    yend = 2900,
    colour = suave,
    linewidth = 0.4,
    linetype = "22"
  ) +
  scale_colour_manual(values = colores, breaks = names(colores), name = NULL) +
  scale_x_date(
    date_breaks = "6 months",
    date_labels = "%m/%Y",
    expand = expansion(mult = 0.01)
  ) +
  scale_y_continuous(
    labels = \(x) format(x, big.mark = ".", decimal.mark = ","),
    limits = c(0, 3200),
    expand = c(0, 0)
  ) +
  labs(
    title = titulo,
    subtitle = subtitulo,
    caption = nota,
    x = NULL,
    y = NULL
  ) +
  theme_minimal(base_family = "Texto") +
  theme(
    plot.background = element_rect(fill = fondo, colour = NA),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    panel.grid.major.y = element_line(colour = rejilla, linewidth = 0.5),
    axis.text = element_text(size = 12, colour = suave),
    legend.position = "top",
    legend.justification = "left",
    legend.text = element_text(size = 13, colour = tinta),
    legend.key.width = unit(28, "pt"),
    legend.margin = margin(0, 0, 6, -8),
    plot.margin = margin(30, 35, 20, 30),
    plot.title = element_text(
      family = "Titulo",
      size = 30,
      colour = tinta,
      margin = margin(b = 6)
    ),
    plot.subtitle = element_text(
      size = 15,
      colour = suave,
      margin = margin(b = 10)
    ),
    plot.caption = element_textbox_simple(
      size = 11,
      colour = suave,
      lineheight = 1.4,
      margin = margin(t = 14)
    ),
    plot.title.position = "plot",
    plot.caption.position = "plot"
  )

grafico

# Guardar -----------------------------------------------------------------
# 1080 x 1350 px, formato vertical 4:5
ggsave(
  file.path(carpeta, "grafico.png"),
  grafico,
  device = agg_png,
  width = 8.5,
  height = 10,
  dpi = 135,
  bg = fondo
)
