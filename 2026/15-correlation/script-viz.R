# Día 15 - Correlation
# #30DayChartChallenge
# Dispersión del presupuesto frente a la taquilla de las películas basadas en videojuegos

# Paquetes ----------------------------------------------------------------
library(tidyverse)
library(ggrepel)
library(ggtext)
library(glue)
library(ragg)
library(tidytuesdayR)

carpeta <- file.path("2026", "15-correlation")

# Colores y tipografía ----------------------------------------------------
# Paul Tol bright (khroma), apta para daltonismo: un color por saga
sagas <- c("Resident Evil", "Tomb Raider", "Assassin's Creed", "Mario", "Sonic", "Pokémon")
colores <- setNames(as.character(khroma::colour("bright")(7))[1:6], sagas)
fondo <- "#F5F6F8"
tinta <- "#1F2430"
suave <- "#7C8394"
resto <- "#C3C8D2"

systemfonts::clear_registry()
systemfonts::register_font("Titulo", plain = file.path(carpeta, "fuentes", "Staatliches-Regular.ttf"))
systemfonts::register_font(
    "Texto",
    plain = file.path(carpeta, "fuentes", "AsapCondensed-Regular.ttf"),
    bold = file.path(carpeta, "fuentes", "AsapCondensed-Bold.ttf")
)

# Datos -------------------------------------------------------------------
# Fuente: Films Based on Video Games vía TidyTuesday (2026-06-09)
estrenos <- tidytuesdayR::tt_load("2026-06-09")$game_films |>
    filter(category == "Theatrical releases", worldwide_box_office_currency == "$")


# Presupuesto en dólares; viene como rango y uso el punto medio
peliculas <- estrenos |>
    filter(budget_currency == "$", !is.na(budget_high), !is.na(worldwide_box_office)) |>
    mutate(
        presupuesto = (budget_low + budget_high) / 2 / 1e6,
        taquilla = worldwide_box_office / 1e6,
        saga = case_when(
            str_detect(title, "Resident Evil") ~ "Resident Evil",
            str_detect(title, "Tomb Raider") ~ "Tomb Raider",
            str_detect(title, "Assassin's Creed") ~ "Assassin's Creed",
            str_detect(title, "Mario") ~ "Mario",
            str_detect(title, "Sonic") ~ "Sonic",
            str_detect(title, "Pokémon") ~ "Pokémon",
            .default = "Otras"
        ),
        saga = factor(saga, levels = c(sagas, "Otras"))
    )

stopifnot(nrow(peliculas) == 60)

# Un nombre por saga, elegido entre los puntos más despejados
con_nombre <- c("Resident Evil: The Final Chapter", "Lara Croft: Tomb Raider – The Cradle of Life", "Assassin's Creed",
                "The Super Mario Bros. Movie", "Sonic the Hedgehog 3", "Pokémon: The First Movie")
stopifnot(all(con_nombre %in% peliculas$title))

# Textos ------------------------------------------------------------------
titulo <- "Presupuesto y taquilla mundial"
subtitulo <- "En millones de dólares, de 60 películas basadas en videojuegos."
nota <- "Datos Films Based on Video Games vía TidyTuesday · #30DayChartChallenge Día 15 Correlation · Linda Cabrera Orellana"

# Gráfico -----------------------------------------------------------------
marcas <- c(1, 3, 10, 30, 100, 300, 1000)

grafico <- ggplot(peliculas, aes(presupuesto, taquilla)) +
    # tendencia lineal sobre los logaritmos, con su banda de confianza
    geom_smooth(method = "lm", formula = y ~ x, colour = tinta, fill = tinta, alpha = 0.08, linewidth = 0.8) +
    # los grises primero para que queden debajo de los colores
    geom_point(data = filter(peliculas, saga == "Otras"), aes(colour = saga), size = 3) +
    geom_point(data = filter(peliculas, saga != "Otras"), aes(colour = saga), size = 4) +
    # todas las películas entran en el repel, con nombre vacío las que no lo llevan, para que esquive todos los puntos
    geom_text_repel(data = mutate(peliculas, etiqueta = if_else(title %in% con_nombre, title, "")),
                    aes(label = etiqueta, colour = saga), family = "Texto", point.size = 4, show.legend = FALSE,
                    fontface = "bold", size = 3.6, box.padding = 0.5, force = 4, max.time = 3,
                    min.segment.length = 0, segment.size = 0.3, max.overlaps = Inf, seed = 15) +
    scale_colour_manual(values = c(colores, "Otras" = resto), name = NULL, drop = FALSE,
                        guide = guide_legend(nrow = 1, override.aes = list(size = 4))) +
    scale_x_log10(breaks = marcas, labels = format(marcas, big.mark = "."), limits = c(2, 200), expand = c(0, 0)) +
    scale_y_log10(breaks = c(0.3, marcas), labels = c("0,3", format(marcas, big.mark = ".")),
                  limits = c(0.1, 2000), expand = c(0, 0)) +
    coord_cartesian(clip = "off") +
    labs(title = titulo, subtitle = subtitulo, caption = nota, x = "Presupuesto", y = "Taquilla mundial") +
    theme_minimal(base_family = "Texto") +
    theme(
        plot.background = element_rect(fill = fondo, colour = NA),
        panel.grid.minor = element_blank(),
        panel.grid.major = element_line(colour = "#E1E4EA", linewidth = 0.4),
        axis.text = element_text(size = 12, colour = suave),
        axis.title = element_text(size = 13, colour = suave),
        axis.title.x = element_text(margin = margin(t = 8)),
        axis.title.y = element_text(margin = margin(r = 8)),
        plot.margin = margin(30, 35, 20, 30),
        plot.title = element_text(family = "Titulo", size = 34, colour = tinta, margin = margin(b = 6)),
        plot.subtitle = element_text(size = 15, colour = suave, margin = margin(b = 16)),
        plot.caption = element_textbox_simple(size = 11, colour = suave, lineheight = 1.4, margin = margin(t = 14)),
        legend.position = "bottom",
        legend.justification = "left",
        legend.text = element_text(size = 12, colour = tinta),
        legend.margin = margin(t = 6, l = -30),
        plot.title.position = "plot",
        plot.caption.position = "plot"
    )

grafico

# Guardar -----------------------------------------------------------------
# 1080 x 1350 px, formato vertical 4:5
ggsave(file.path(carpeta, "grafico.png"), grafico, device = agg_png,
       width = 8.5, height = 10, dpi = 135, bg = fondo)
