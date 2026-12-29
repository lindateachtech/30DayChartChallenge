# 30DayChartChallenge

Mi participación en el [#30DayChartChallenge](https://github.com/30DayChartChallenge), un proyecto de visualización de datos desarrollado en **R**.

El objetivo es trabajar un tipo de gráfico cada día, de los más habituales a los más complejos, con conjuntos de datos sobre temas que todo el mundo reconoce, como el cine, el deporte o la historia.

## Estado
Edición 2026 en curso: están publicados los días 1 a 18 y faltan del 19 al 30.

## Galería

<a href="2026/01-part-to-whole/"><img src="2026/01-part-to-whole/grafico.png" width="130"/></a> <a href="2026/02-pictogram/"><img src="2026/02-pictogram/grafico.png" width="130"/></a> <a href="2026/03-mosaic/"><img src="2026/03-mosaic/grafico.png" width="130"/></a> <a href="2026/04-slope/"><img src="2026/04-slope/grafico.png" width="130"/></a> <a href="2026/05-experimental/"><img src="2026/05-experimental/grafico.png" width="130"/></a> <a href="2026/06-rsf-data-day/"><img src="2026/06-rsf-data-day/grafico.png" width="130"/></a>

<a href="2026/07-multiscale/"><img src="2026/07-multiscale/grafico.png" width="130"/></a> <a href="2026/08-circular/"><img src="2026/08-circular/grafico.png" width="130"/></a> <a href="2026/09-wealth/"><img src="2026/09-wealth/grafico.png" width="130"/></a> <a href="2026/10-pop-culture/"><img src="2026/10-pop-culture/grafico.png" width="130"/></a> <a href="2026/11-physical/"><img src="2026/11-physical/grafico.png" width="130"/></a> <a href="2026/12-flowing-data/"><img src="2026/12-flowing-data/grafico.png" width="130"/></a>

<a href="2026/13-ecosystems/"><img src="2026/13-ecosystems/grafico.png" width="130"/></a> <a href="2026/14-trade/"><img src="2026/14-trade/grafico.png" width="130"/></a> <a href="2026/15-correlation/"><img src="2026/15-correlation/grafico.png" width="130"/></a> <a href="2026/16-causation/"><img src="2026/16-causation/grafico.png" width="130"/></a>  <a href="2026/17-remake/"><img src="2026/17-remake/grafico.png" width="130"/></a>  <a href="2026/18-unicef-data-day/"><img src="2026/18-unicef-data-day/grafico.png" width="130"/></a>

## Estructura

``` text
30DayChartChallenge/
├── 2026/              Gráficos de la edición 2026
├── plantillas/dia/    Plantilla para nuevos gráficos
├── R/                 Funciones y utilidades compartidas
└── LICENSE            Licencias del código y del contenido
```

Cada día tiene su propia carpeta, por ejemplo, `2026/01-part-to-whole/`, que contiene:

- `README.md`: pregunta, fuentes, decisiones de diseño e interpretación del gráfico.
- `script-viz.R`: código R utilizado para generar la visualización.
- Imagen final de la visualización.

## Proceso creativo

Las visualizaciones combinan análisis de datos, diseño y programación en R, utilizando inteligencia artificial como apoyo al desarrollo técnico.

**Mi proceso de trabajo incluye:**

1.  **Exploración de datos:** selección del conjunto de datos, identificación de patrones y definición de la pregunta.
2.  **Enfoque:** elección del tipo de gráfico, de qué mostrar y de qué dejar fuera.
3.  **Diseño:** definición de la representación gráfica, composición, paleta de colores, tipografía y anotaciones.
4.  **Implementación:** desarrollo en R con asistencia de Claude para agilizar la programación y explorar soluciones técnicas.
5.  **Revisión:** validación de datos, ajustes del código y refinamiento visual de la composición final.

## Reproducir un gráfico

Los gráficos están desarrollados en R. Los paquetes necesarios se indican al principio de cada script.

Para reproducir una visualización, abre el proyecto en RStudio y ejecuta el archivo `script-viz.R` correspondiente al día, siguiendo las instrucciones específicas de su carpeta.

Para crear la estructura de un nuevo día, desde la raíz del proyecto:

``` r
source("R/nuevo_dia.R")
nuevo_dia(1, "part-to-whole")
```

## Datos y fuentes

Trabajo con conjuntos de datos públicos, entre ellos:

- [Rdatasets](https://vincentarelbundock.github.io/Rdatasets/)
- [TidyTuesday](https://github.com/rfordatascience/tidytuesday)
- [Wyscout Soccer Match Event Dataset](https://github.com/koenvo/wyscout-soccer-match-event-dataset)
- Conjuntos de datos propuestos por el propio #30DayChartChallenge.

Cada visualización incluye sus fuentes y, cuando corresponde, las decisiones metodológicas y limitaciones relevantes para interpretar los resultados.

Los datos no se redistribuyen con licencia propia: mantienen las condiciones de su fuente original, que debes consultar antes de reutilizarlos.

## Licencia

Este proyecto se distribuye bajo la licencia [MIT](LICENSE). Los datos mantienen la licencia de su fuente original, que debes consultar antes de reutilizarlos.
