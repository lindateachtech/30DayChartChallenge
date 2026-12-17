# Día 14 - Trade
# #30DayChartChallenge
# Diagrama aluvial de las licencias de videojuegos que llegan al cine: de la editora a la distribuidora

# Paquetes ----------------------------------------------------------------
library(tidyverse)
library(ggalluvial)
library(ggtext)
library(glue)
library(ragg)
library(tidytuesdayR)

carpeta <- file.path("2026", "14-trade")

# Colores y tipografía ----------------------------------------------------
# CARTO Bold (rcartocolor): los tonos más vivos para que contrasten con el fondo casi negro
vivos <- rcartocolor::carto_pal(12, "Bold")[c(4, 5, 2, 7, 6, 9, 8, 10)]
otras <- "#4A5063"
fondo <- "#0F1117"
texto <- "#ECEEF3"
suave <- "#9AA0B2"

systemfonts::clear_registry()
systemfonts::register_font("Titulo", plain = file.path(carpeta, "fuentes", "ArchivoBlack-Regular.ttf"))
systemfonts::register_font(
    "Texto",
    plain = file.path(carpeta, "fuentes", "CabinCondensed-Regular.ttf"),
    bold = file.path(carpeta, "fuentes", "CabinCondensed-Bold.ttf")
)

# Datos -------------------------------------------------------------------
# Fuente: Films Based on Video Games vía TidyTuesday (2026-06-09)
peliculas <- tidytuesdayR::tt_load("2026-06-09")$game_films |>
    filter(category == "Theatrical releases", !is.na(original_game_publisher), !is.na(distributor),
           distributor != "TBA") |>
    mutate(
        # con varios valores me quedo con el primero: la editora principal y la distribuidora del estreno
        editora = str_remove(original_game_publisher, " \\|.*"),
        distribuidora = str_remove(distributor, " \\|.*"),
        distribuidora = if_else(str_starts(distribuidora, "Sony Pictures"), "Sony Pictures", distribuidora),
        editora = recode(editora, "Sony Interactive Entertainment" = "Sony Interactive"),
    )

stopifnot(nrow(peliculas) == 198)

# Las 8 principales de cada lado; el resto va a "Otras"
principales <- function(x, n = 8, otras) {
    top <- names(sort(table(x), decreasing = TRUE))[1:n]
    factor(if_else(x %in% top, x, otras), levels = c(top, otras))
}

flujos <- peliculas |>
    mutate(
        editora = principales(editora, otras = "Otras editoras"),
        distribuidora = principales(distribuidora, otras = "Otras distribuidoras")
    ) |>
    count(editora, distribuidora, name = "peliculas") |>
    mutate(origen = editora)     # copia de la editora para colorear el flujo entero

colores <- setNames(c(vivos, otras), levels(flujos$origen))

# Formato largo de ggalluvial para poder etiquetar cada columna por separado
lodes <- to_lodes_form(flujos, axes = c("editora", "distribuidora"), key = "eje", value = "grupo",
                       id = "flujo") |>
    mutate(eje = as.integer(eje))

# Textos ------------------------------------------------------------------
titulo <- "Del videojuego a la pantalla de cine"
subtitulo <- glue("Las {nrow(peliculas)} películas basadas en videojuegos estrenadas en cines con distribuidora conocida.")
nota <- "Datos Films Based on Video Games vía TidyTuesday · #30DayChartChallenge Día 14 Trade · Linda Cabrera Orellana"
cabeceras <- tibble(eje = 1:2, label = c("Editora del juego", "Distribuidora de la película"))

# Gráfico -----------------------------------------------------------------
ancho <- 0.07
etiqueta <- function(eje_n, hjust, nudge) {
    geom_text(data = filter(lodes, eje == eje_n), stat = "stratum",
              aes(x = eje, stratum = grupo, alluvium = flujo, y = peliculas,
                  label = after_stat(glue("{stratum}  {count}"))),
              family = "Texto", size = 3.9, colour = texto, hjust = hjust, nudge_x = nudge)
}

grafico <- ggplot(lodes, aes(x = eje, stratum = grupo, alluvium = flujo, y = peliculas)) +
    geom_flow(aes(fill = origen), width = ancho, alpha = 0.85, colour = fondo, linewidth = 0.2) +
    # cada bloque se rellena con los colores de las editoras que llegan a él
    geom_lode(aes(fill = origen), width = ancho, alpha = 1, colour = NA) +
    geom_stratum(width = ancho, fill = NA, colour = fondo, linewidth = 0.8) +
    etiqueta(1, hjust = 1, nudge = -ancho / 2 - 0.02) +
    etiqueta(2, hjust = 0, nudge = ancho / 2 + 0.02) +
    geom_text(data = cabeceras, aes(x = eje, y = 205, label = label), inherit.aes = FALSE, family = "Texto",
              fontface = "bold", size = 4.6, colour = suave) +
    scale_fill_manual(values = colores, guide = "none") +
    scale_x_continuous(limits = c(0.55, 2.45), expand = c(0, 0)) +
    scale_y_continuous(limits = c(0, 210), expand = c(0, 0)) +
    coord_cartesian(clip = "off") +
    labs(title = titulo, subtitle = subtitulo, caption = nota) +
    theme_void(base_family = "Texto") +
    theme(
        plot.background = element_rect(fill = fondo, colour = NA),
        plot.margin = margin(30, 30, 20, 30),
        plot.title = element_text(family = "Titulo", size = 27, colour = texto, margin = margin(b = 8)),
        plot.subtitle = element_text(size = 14, colour = suave, margin = margin(b = 16)),
        plot.caption = element_textbox_simple(size = 10.5, colour = suave, lineheight = 1.35, margin = margin(t = 14)),
        plot.title.position = "plot",
        plot.caption.position = "plot"
    )

grafico

# Guardar -----------------------------------------------------------------
# 1080 x 1350 px, formato vertical 4:5
ggsave(file.path(carpeta, "grafico.png"), grafico, device = agg_png,
       width = 8.5, height = 10, dpi = 135, bg = fondo)
