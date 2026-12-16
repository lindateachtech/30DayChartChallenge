# Día 13 - Ecosystems
# #30DayChartChallenge
# Diagrama de arcos de los actores españoles que comparten reparto en el catálogo de Netflix

# Paquetes ----------------------------------------------------------------
library(tidyverse)
library(igraph)
library(ggtext)
library(glue)
library(ragg)
library(tidytuesdayR)

carpeta <- file.path("2026", "13-ecosystems")

# Colores y tipografía ----------------------------------------------------
# CARTO Safe (rcartocolor), apta para daltonismo
paleta <- as.character(paletteer::paletteer_d("ggthemes::Nuriel_Stone"))
fondo <- "#F7F3EC"
tinta <- "#2A2622"
suave <- "#8A8178"
entre <- "#CFC7BC"

systemfonts::clear_registry()
systemfonts::register_font("Titulo", plain = file.path(carpeta, "fuentes", "DMSerifDisplay-Regular.ttf"))
systemfonts::register_font(
    "Texto",
    plain = file.path(carpeta, "fuentes", "AlegreyaSans-Regular.ttf"),
    bold = file.path(carpeta, "fuentes", "AlegreyaSans-Bold.ttf")
)

# Datos -------------------------------------------------------------------
# Fuente: Netflix Titles vía TidyTuesday (2021-04-20)
netflix <- tidytuesdayR::tt_load("2021-04-20")$netflix_titles

reparto <- netflix |>
    filter(str_detect(country, "Spain"), !is.na(cast)) |>
    select(show_id, actor = cast) |>
    separate_rows(actor, sep = ",\\s*") |>
    distinct()

actores <- reparto |> count(actor, name = "titulos") |> filter(titulos >= 5)
reparto <- reparto |> semi_join(actores, by = "actor")

# Una arista por pareja que comparte al menos un título; el peso es cuántos comparten
aristas <- reparto |>
    inner_join(reparto, by = "show_id", relationship = "many-to-many") |>
    filter(actor.x < actor.y) |>
    count(actor.x, actor.y, name = "peso")

stopifnot(nrow(actores) == 40, nrow(aristas) == 175)

# Comunidades con Louvain; cada grupo se nombra por su actor con más títulos
red <- graph_from_data_frame(aristas, directed = FALSE, vertices = actores)
set.seed(1)
actores$grupo <- membership(cluster_louvain(red, weights = E(red)$peso))
actores$conexiones <- degree(red)[actores$actor]

grupos <- actores |>
    group_by(grupo) |>
    summarise(n = n(), referente = actor[which.max(titulos)]) |>
    arrange(desc(n)) |>
    mutate(color = paleta[c(1, 2, 3, 4, 7, 8)][row_number()])

# Orden en la línea: grupos de mayor a menor y, dentro, por número de títulos
actores <- actores |>
    left_join(select(grupos, grupo, color, orden_grupo = n), by = "grupo") |>
    arrange(desc(orden_grupo), grupo, desc(titulos), actor) |>
    mutate(y = rev(row_number()))

# Arcos: semicírculos hacia la derecha, aplastados para que quepan en el ancho
k <- 11 / (max(actores$y) / 2)
arcos <- aristas |>
    left_join(select(actores, actor, y_a = y, g_a = grupo, color), by = c("actor.x" = "actor")) |>
    left_join(select(actores, actor, y_b = y, g_b = grupo), by = c("actor.y" = "actor")) |>
    mutate(id = row_number(), mismo = g_a == g_b, color = if_else(mismo, color, entre)) |>
    rowwise() |>
    reframe(id, peso, mismo, color, t = seq(0, pi, length.out = 60),
            x = k * abs(y_a - y_b) / 2 * sin(t),
            y = (y_a + y_b) / 2 + abs(y_a - y_b) / 2 * cos(t))

# Textos ------------------------------------------------------------------
titulo <- "El ecosistema de actores españoles en Netflix"
subtitulo <- "Actores con cinco o más títulos españoles en el catálogo de 2021, unidos si comparten reparto."
nota <- "Datos Netflix Titles vía TidyTuesday · #30DayChartChallenge Día 13 Ecosystems · Linda Cabrera Orellana"

# Gráfico -----------------------------------------------------------------
grafico <- ggplot() +
    geom_path(data = filter(arcos, !mismo), aes(x, y, group = id, linewidth = peso), colour = entre, alpha = 0.55) +
    geom_path(data = filter(arcos, mismo), aes(x, y, group = id, linewidth = peso, colour = color)) +
    geom_point(data = actores, aes(0, y, size = titulos, colour = color)) +
    geom_text(data = actores, aes(-0.45, y, label = actor, colour = color), family = "Texto", fontface = "bold",
              size = 4.1, hjust = 1) +
    geom_text(data = actores, aes(-6.2, y, label = titulos), family = "Texto", size = 4.6, colour = suave, hjust = 0) +
    annotate("text", x = -6.2, y = max(actores$y) + 1.1, label = "Títulos", family = "Texto", size = 4.2,
             colour = suave, hjust = 0) +
    scale_colour_identity() +
    scale_linewidth(range = c(0.35, 1.6), guide = "none") +
    scale_size(range = c(1.8, 5), guide = "none") +
    scale_x_continuous(limits = c(-6.3, 11.3), expand = c(0, 0)) +
    scale_y_continuous(limits = c(0.4, max(actores$y) + 1.5), expand = c(0, 0)) +
    coord_cartesian(clip = "off") +
    labs(title = titulo, subtitle = subtitulo, caption = nota) +
    theme_void(base_family = "Texto") +
    theme(
        plot.background = element_rect(fill = fondo, colour = NA),
        plot.margin = margin(30, 35, 20, 35),
        plot.title = element_text(family = "Titulo", size = 25, colour = tinta, margin = margin(b = 6)),
        plot.subtitle = element_text(size = 13.5, colour = suave, margin = margin(b = 14)),
        plot.caption = element_textbox_simple(size = 11, colour = suave, lineheight = 1.35, margin = margin(t = 14)),
        plot.title.position = "plot",
        plot.caption.position = "plot"
    )

grafico

# Guardar -----------------------------------------------------------------
# 1080 x 1350 px, formato vertical 4:5
ggsave(file.path(carpeta, "grafico.png"), grafico, device = agg_png,
       width = 8.5, height = 10, dpi = 135, bg = fondo)
