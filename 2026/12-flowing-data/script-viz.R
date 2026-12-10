# Día 12 - FlowingData Theme
# #30DayChartChallenge
# Beeswarm al estilo FlowingData de los días que pasan en el refugio los gatos negros frente al resto

# Paquetes ----------------------------------------------------------------
library(tidyverse)
library(ggtext)
library(glue)
library(ragg)

carpeta <- file.path("2026", "12-flowing-data")

# Colores y tipografía ----------------------------------------------------
# Negro para los gatos negros y naranja y verde azulado de Paul Tol vibrant (khroma)
colores <- c(
  "Gatos negros" = "#2B2B2B",
  "Gatos de otros colores" = khroma::colour("vibrant")(7)[[1]]
)
mediana_color <- khroma::colour("vibrant")(7)[[6]] # verde azulado, distinto de los dos grupos
fondo <- "#FAF8F4"
tinta <- "#2E2B28"
suave <- "#8C857C"
rejilla <- "#E6E1D9"

systemfonts::clear_registry()
systemfonts::register_font(
  "Texto",
  plain = file.path(carpeta, "fuentes", "Lato-Regular.ttf"),
  bold = file.path(carpeta, "fuentes", "Lato-Bold.ttf")
)
systemfonts::register_font(
  "Titulo",
  plain = file.path(carpeta, "fuentes", "Lato-Black.ttf")
)

# Datos -------------------------------------------------------------------
# Fuente: modeldata::cat_adoption vía Rdatasets (refugio de Long Beach, California)
gatos <- read_csv(
  "https://vincentarelbundock.github.io/Rdatasets/csv/modeldata/cat_adoption.csv",
  show_col_types = FALSE
) |>
  filter(event == 1) |> # adoptados o devueltos a su dueño
  mutate(color = if_else(black == 1, names(colores)[1], names(colores)[2]))

stopifnot(nrow(gatos) == 1434)

# Los días son enteros: muevo cada gato al azar dentro de su día para deshacer los empates
set.seed(12)
gatos <- gatos |>
  mutate(
    y = log10(time + runif(n(), -0.5, 0.5)),
    grupo = match(color, names(colores)),
    x = grupo +
      vipor::offsetX(y, x = grupo, width = 0.17, method = "quasirandom")
  )

medianas <- gatos |>
  group_by(color, grupo) |>
  summarise(mediana = median(time), n = n(), .groups = "drop")

# Ejes y textos -----------------------------------------------------------
marcas <- tibble(dias = c(10, 20, 50, 100, 200, 500, 1000)) |>
  mutate(
    y = log10(dias),
    etiqueta = format(dias, big.mark = ".", decimal.mark = ",", trim = TRUE)
  )

titulo <- "Los gatos negros en el refugio"
subtitulo <- "Días que pasaron en el refugio de Long Beach (California) hasta salir con una familia."
nota <- "Datos modeldata::cat_adoption vía Rdatasets · #30DayChartChallenge Día 12 · Linda Cabrera Orellana"

# Gráfico -----------------------------------------------------------------
grafico <- ggplot() +
  geom_segment(
    data = marcas,
    aes(x = 0.4, xend = 2.6, y = y, yend = y),
    colour = rejilla,
    linewidth = 0.4
  ) +
  geom_text(
    data = marcas,
    aes(x = 0.4, y = y + 0.015, label = etiqueta),
    family = "Texto",
    size = 3.6,
    colour = suave,
    hjust = 0,
    vjust = 0
  ) +
  annotate(
    "text",
    x = 0.4,
    y = log10(1000) + 0.07,
    label = "días",
    family = "Texto",
    size = 3.6,
    colour = suave,
    hjust = 0,
    vjust = 0
  ) +
  geom_point(data = gatos, aes(x, y, colour = color), size = 1.3, alpha = 0.9) +
  geom_segment(
    data = medianas,
    aes(
      x = grupo - 0.26,
      xend = grupo + 0.26,
      y = log10(mediana),
      yend = log10(mediana)
    ),
    colour = fondo,
    linewidth = 1.2
  ) +
  geom_segment(
    data = medianas,
    aes(
      x = grupo - 0.26,
      xend = grupo + 0.26,
      y = log10(mediana),
      yend = log10(mediana)
    ),
    colour = mediana_color,
    linewidth = 1,
    lineend = "round"
  ) +
  geom_richtext(
    data = medianas,
    aes(
      grupo + 0.28,
      log10(mediana),
      label = glue("Mediana<br>**{mediana} días**")
    ),
    family = "Texto",
    size = 4,
    colour = mediana_color,
    hjust = 0,
    fill = NA,
    label.colour = NA,
    lineheight = 1
  ) +
  scale_colour_manual(
    values = colores,
    name = NULL,
    breaks = names(colores),
    guide = guide_legend(override.aes = list(size = 4, alpha = 1))
  ) +
  scale_x_continuous(limits = c(0.4, 2.6), expand = c(0, 0)) +
  scale_y_continuous(limits = c(log10(7.4), log10(1300)), expand = c(0, 0)) +
  coord_cartesian(clip = "off") +
  labs(title = titulo, subtitle = subtitulo, caption = nota) +
  theme_void(base_family = "Texto") +
  theme(
    plot.background = element_rect(fill = fondo, colour = NA),
    plot.margin = margin(35, 35, 20, 35),
    plot.title = element_text(
      family = "Titulo",
      size = 27,
      colour = tinta,
      margin = margin(b = 8)
    ),
    plot.subtitle = element_text(
      size = 13.5,
      colour = suave,
      margin = margin(b = 10)
    ),
    plot.caption = element_textbox_simple(
      size = 10,
      colour = suave,
      lineheight = 1.35,
      margin = margin(t = 15)
    ),
    legend.position = "top",
    legend.justification = "left",
    legend.direction = "horizontal",
    legend.margin = margin(0, 0, 10, -5),
    legend.text = element_text(size = 13, colour = tinta),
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
