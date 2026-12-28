# Día 17 - Remake

<img src="grafico.png" alt="Diagrama de dispersión de la estatura media de los padres frente a la de sus hijos en centímetros" width="350"/> <br>

## Pregunta

¿Los hijos de padres muy altos son igual de altos que ellos?

## Gráfico

Es un remake del diagrama que Francis Galton publicó en 1886 en el artículo [Regression towards mediocrity in hereditary stature](http://galton.org/essays/1880-1889/galton-1886-jaigi-regression-stature.pdf), el texto con el que se popularizó la palabra regresión. Galton cruzó la estatura media de cada pareja de padres con la de sus hijos en una tabla de conteos y dibujó encima elipses que unían las celdas con frecuencias parecidas. En mi versión cada punto es una celda de esa tabla, su tamaño es el número de hijos y las elipses punteadas recogen el 50 % y el 90 % de los datos.

Para leerlo hay que comparar las dos líneas. La negra marca dónde estarían los hijos si midieran exactamente lo mismo que sus padres, y la rosa es la recta de regresión que sale de los datos, con una pendiente de 0,65, así que por cada centímetro que los padres se alejan de la media, los hijos se alejan solo unos 0,65 cm. Por eso a la derecha la línea rosa queda por debajo de la negra, los hijos de padres altos son altos pero menos que sus padres, y a la izquierda queda por encima, los hijos de padres bajos son algo más altos que ellos. Galton lo llamó regresión hacia la mediocridad y calculó una proporción de 2 a 3, muy cerca de lo que da hoy un `lm()`.

<img src="original.png" alt="Lámina original de Galton de 1886 con la tabla de estaturas de padres e hijos y las elipses dibujadas sobre ella" width="350"/> <br>

## Datos

La tabla de Galton con 928 hijos adultos de 205 parejas, del paquete HistData. Las estaturas venían en pulgadas y las pasé a centímetros, y las de las mujeres están multiplicadas por 1,08, como hizo Galton para poder compararlas con las de los hombres.

## Limitaciones

- El factor 1,08 es una decisión de Galton, así que las estaturas de hijas y madres no son las reales.
- Las filas extremas de la tabla agrupan a quienes miden menos o más de cierto valor, por eso los puntos de arriba y abajo no son medidas exactas.
- La correlación es moderada, 0,46, así que la recta resume una tendencia y hay mucha dispersión alrededor.

## Lo que aprendí

- La palabra regresión nace de este gráfico, de ver que los hijos vuelven hacia la media.
- `stat_ellipse()` dibuja elipses de confianza sin calcular nada a mano.
- Con datos agrupados en tabla, `count()` y el tamaño del punto evitan que miles de puntos caigan unos encima de otros.

## Difusión

Pendiente
