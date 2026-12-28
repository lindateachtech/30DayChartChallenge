# Día 17 - Remake
# #30DayChartChallenge
# Remake del diagrama de Galton (1886) sobre la estatura de padres e hijos y la regresión a la media

# Paquetes ----------------------------------------------------------------
library(tidyverse)
library(ggtext)
library(glue)
library(ragg)
library(HistData)

carpeta <- file.path("2026", "17-remake")

# Colores y tipografía ----------------------------------------------------
# Okabe-Ito (R base), apta para daltonismo
vibrante <- palette.colors(palette = "Okabe-Ito")
puntos <- vibrante[5] # amarillo
regresion <- vibrante[4] # verde
fondo <- "#B8B3D9"
tinta <- "#221E36"
suave <- "#4F4870"
rejilla <- "#A8A2CD"


systemfonts::clear_registry()
systemfonts::register_font(
  "Titulo",
  plain = file.path(carpeta, "fuentes", "IMFeENrm28P.ttf")
)
systemfonts::register_font(
  "Texto",
  plain = file.path(carpeta, "fuentes", "PTSans-Regular.ttf"),
  bold = file.path(carpeta, "fuentes", "PTSans-Bold.ttf")
)

# Datos -------------------------------------------------------------------
# Fuente: HistData::Galton, 928 hijos de 205 parejas, estaturas en pulgadas que paso a centímetros
galton <- Galton |>
  as_tibble() |>
  mutate(padres = parent * 2.54, hijos = child * 2.54)

stopifnot(nrow(galton) == 928)

conteo <- galton |> count(padres, hijos)
modelo <- lm(hijos ~ padres, data = galton)
pendiente <- coef(modelo)[["padres"]]
media_padres <- mean(galton$padres)
media_hijos <- mean(galton$hijos)

# Ejemplo: los padres más altos y la estatura que predice la recta para sus hijos
alto <- max(galton$padres)
pred_alto <- predict(modelo, tibble(padres = alto))
cm <- \(x) format(round(x), decimal.mark = ",")

# Textos ------------------------------------------------------------------
titulo <- "Estatura de padres e hijos según Galton"
subtitulo <- "En centímetros, de 928 hijos y la media de sus padres, Inglaterra, 1886."
nota <- "Datos HistData::Galton · #30DayChartChallenge Día 17 Remake · Linda Cabrera Orellana"
texto_igual <- "**Línea negra**<br>hijos que miden lo mismo que sus padres"
texto_recta <- glue(
  "**Línea verde (Galton)**<br>por cada cm de los padres,<br>los hijos suman {format(round(pendiente, 2), decimal.mark = ',')} cm"
)


# Gráfico -----------------------------------------------------------------
grafico <- ggplot(galton, aes(padres, hijos)) +
  stat_ellipse(level = 0.5, colour = suave, linewidth = 0.4, linetype = "22") +
  stat_ellipse(level = 0.9, colour = suave, linewidth = 0.4, linetype = "22") +
  geom_abline(slope = 1, intercept = 0, colour = tinta, linewidth = 0.6) +
  geom_point(
    data = conteo,
    aes(size = n),
    shape = 21,
    fill = puntos,
    colour = tinta,
    alpha = 0.9,
    stroke = 0.25
  ) +
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    se = FALSE,
    colour = regresion,
    linewidth = 1.3,
    fullrange = TRUE
  ) +
  annotate(
    "richtext",
    x = 160.5,
    y = 189.5,
    label = texto_igual,
    family = "Texto",
    size = 4.2,
    colour = tinta,
    hjust = 0,
    vjust = 1,
    fill = NA,
    label.colour = NA,
    lineheight = 1.25,
    label.padding = unit(0, "pt")
  ) +
  annotate(
    "richtext",
    x = 160.5,
    y = 186.5,
    label = texto_recta,
    family = "Texto",
    size = 4.2,
    colour = regresion,
    hjust = 0,
    vjust = 1,
    fill = NA,
    label.colour = NA,
    lineheight = 1.25,
    label.padding = unit(0, "pt")
  ) +
  scale_size_area(max_size = 12, guide = "none") +
  scale_x_continuous(
    breaks = seq(160, 185, 5),
    limits = c(160, 188),
    expand = c(0, 0)
  ) +
  scale_y_continuous(
    breaks = seq(155, 190, 5),
    limits = c(155, 190),
    expand = c(0, 0)
  ) +
  coord_fixed(clip = "off") +
  labs(
    title = titulo,
    subtitle = subtitulo,
    caption = nota,
    x = "Media de los padres",
    y = "Hijos e hijas"
  ) +
  theme_minimal(base_family = "Texto") +
  theme(
    plot.background = element_rect(fill = fondo, colour = NA),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(colour = rejilla, linewidth = 0.5),
    axis.text = element_text(size = 12, colour = suave),
    axis.title = element_text(size = 13, colour = suave),
    axis.title.x = element_text(margin = margin(t = 8)),
    axis.title.y = element_text(margin = margin(r = 8)),
    plot.margin = margin(30, 35, 20, 30),
    plot.title = element_text(
      family = "Titulo",
      size = 30,
      colour = tinta,
      margin = margin(b = 6)
    ),
    plot.subtitle = element_text(
      size = 14,
      colour = suave,
      margin = margin(b = 18)
    ),
    plot.caption = element_textbox_simple(
      size = 11,
      colour = suave,
      lineheight = 1.4,
      margin = margin(t = 16)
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
