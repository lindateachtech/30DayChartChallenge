# Día 18 - UNICEF

<img src="grafico.png" alt="Matriz de correlaciones en forma de heatmap triangular entre siete indicadores de infancia de UNICEF" width="350"/> <br>

## Pregunta

¿Qué indicadores de infancia van juntos entre países?

## Gráfico

Una matriz de correlaciones cruza cada indicador con todos los demás y pinta en cada celda la fuerza de su relación. Solo muestro la mitad de la matriz porque la otra es su reflejo, y el color va del azul, cuando la correlación es negativa, al rojo, cuando es positiva. He usado la correlación de Spearman, que compara posiciones en vez de valores.

Los indicadores se separan en dos bloques. La mortalidad de menores de 5 años, el retraso del crecimiento y el matrimonio infantil suben juntos, mientras que el agua potable, los partos con personal sanitario y la secundaria completa van en sentido contrario. Las relaciones más fuertes son la del agua potable con la mortalidad infantil, −0,82, y la de la mortalidad con el retraso del crecimiento, 0,81. La vacuna DTP3 es la que menos se relaciona con el resto, con valores entre 0,24 y 0,50 en positivo o negativo, porque muchos países con pocos recursos alcanzan coberturas altas.

## Datos

Siete indicadores del UNICEF Data Warehouse descargados con el paquete unicefData, con el último dato disponible de cada país. Son mortalidad de menores de 5 años, retraso del crecimiento, matrimonio infantil antes de los 18 en mujeres de 20 a 24 años, partos atendidos por personal sanitario, cobertura de la vacuna DTP3, población con al menos agua potable básica y finalización de la secundaria superior. Quité los agregados regionales y me quedé con los países.

## Limitaciones

- Cada país aporta su último dato, así que los años no coinciden entre indicadores.
- El número de países cambia según el par, porque no todos tienen todos los indicadores.
- La secundaria completa tiene datos antiguos, entre 2010 y 2020, y casi no incluye países de renta alta.
- Correlación no es causalidad, la mayoría de estos indicadores dependen de la riqueza de cada país.

## Lo que aprendí

- unicefData descarga datos de UNICEF desde R, aunque al pedir varios indicadores juntos falla y hay que descargarlos uno a uno.

## Difusión

Pendiente
