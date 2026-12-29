# Día 18 - UNICEF
# #30DayChartChallenge
# Matriz de correlaciones entre siete indicadores de infancia de UNICEF por país

# Paquetes ----------------------------------------------------------------
library(tidyverse)
library(ggtext)
library(glue)
library(ragg)
library(unicefData)
library(ggcorrplot)

carpeta <- file.path("2026", "18-unicef-data-day")

# Colores y tipografía ----------------------------------------------------
# Paul Tol sunset (khroma), divergente y apta para daltonismo: extremos y centro
sunset <- as.character(khroma::colour("sunset")(11))
divergente <- sunset[c(1, 6, 11)]
fondo <- "#F1F3F7"
tinta <- "#1C2233"
suave <- "#5C6478"

systemfonts::clear_registry()
systemfonts::register_font(
  "Titulo",
  plain = file.path(carpeta, "fuentes", "BebasNeue-Regular.ttf")
)
systemfonts::register_font(
  "Texto",
  plain = file.path(carpeta, "fuentes", "Barlow-Regular.ttf"),
  bold = file.path(carpeta, "fuentes", "Barlow-SemiBold.ttf")
)

# Datos -------------------------------------------------------------------
# Fuente: UNICEF Data Warehouse vía unicefData, último dato disponible de cada país
indicadores <- c(
  "CME_MRY0T4" = "Mortalidad\nmenores de 5",
  "NT_ANT_HAZ_NE2" = "Retraso del\ncrecimiento",
  "PT_F_20-24_MRD_U18_TND" = "Matrimonio\ninfantil",
  "MNCH_SAB" = "Partos con\npersonal sanitario",
  "IM_DTP3" = "Vacuna\nDTP3",
  "WS_PPL_W-ALB" = "Agua potable\nbásica",
  "ED_CR_L3" = "Secundaria\ncompleta"
)

archivo <- file.path(carpeta, "unicef.csv")

# unicefData() falla al unir varios dataflows, así que descargo cada indicador por separado
if (!file.exists(archivo)) {
  descargar <- function(codigo) {
    unicefData(indicator = codigo, latest = TRUE) |>
      select(any_of(c("iso3", "country", "indicator", "period", "value")))
  }
  map(names(indicadores), possibly(descargar, otherwise = NULL)) |>
    list_rbind() |>
    write_csv(archivo)
}

# Solo países, los agregados regionales tienen códigos de más de tres letras
paises <- read_csv(archivo, show_col_types = FALSE) |>
  filter(nchar(iso3) == 3, indicator %in% names(indicadores)) |>
  select(iso3, indicator, value) |>
  pivot_wider(names_from = indicator, values_from = value) |>
  select(all_of(names(indicadores)))

names(paises) <- indicadores

# Correlación de Spearman con los países que tienen los dos datos de cada par
correlacion <- cor(paises, method = "spearman", use = "pairwise.complete.obs")
pares <- crossprod(!is.na(as.matrix(paises)))[lower.tri(correlacion)]

# Textos ------------------------------------------------------------------
titulo <- "Indicadores de infancia de UNICEF"
subtitulo <- "Correlación de Spearman entre pares de indicadores por país."
nota <- "Datos UNICEF vía unicefData · #30DayChartChallenge Día 18 UNICEF · Linda Cabrera Orellana"

# Gráfico -----------------------------------------------------------------
grafico <- ggcorrplot(
  correlacion,
  method = "square",
  type = "lower",
  lab = TRUE,
  lab_size = 5,
  colors = divergente,
  outline.color = fondo,
  tl.cex = 12,
  tl.col = tinta,
  tl.srt = 90,
  legend.title = "Correlación"
) +
  labs(title = titulo, subtitle = subtitulo, caption = nota) +
  theme(
    text = element_text(family = "Texto"),
    plot.background = element_rect(fill = fondo, colour = NA),
    panel.background = element_rect(fill = fondo, colour = NA),
    panel.grid = element_blank(),
    legend.position = "top",
    legend.justification = "left",
    legend.title = element_text(size = 12, colour = tinta),
    legend.text = element_text(size = 11, colour = suave),
    legend.key.width = unit(45, "pt"),
    plot.margin = margin(35, 35, 25, 30),
    plot.title = element_text(
      family = "Titulo",
      size = 32,
      colour = tinta,
      margin = margin(b = 4)
    ),
    plot.subtitle = element_text(
      size = 15,
      colour = suave,
      margin = margin(b = 14)
    ),
    plot.caption = element_markdown(
      size = 11,
      colour = suave,
      lineheight = 1.4,
      margin = margin(t = 18)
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
