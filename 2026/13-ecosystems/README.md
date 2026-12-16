# Día 13 - Ecosystems

<img src="grafico.png" alt="Diagrama de arcos con 40 actores españoles en Netflix en una línea vertical, unidos por arcos de colores dentro de seis grupos y arcos grises entre grupos" width="350"/> <br>

## Pregunta

¿Quién trabaja con quién en el cine y las series españolas de Netflix?

## Gráfico

Un diagrama de arcos coloca los nodos de una red en una sola línea y dibuja cada relación como un arco, así que se puede seguir quién se conecta con quién sin el enredo de un grafo tradicional, y los nodos con muchos arcos destacan solos. Aquí cada actor es un punto, su tamaño son sus títulos, cada arco une a dos actores que han compartido reparto y su grosor es cuántos títulos han hecho juntos.

Los 40 actores con cinco o más títulos forman 175 parejas, y el algoritmo de Louvain los separa en seis grupos, aunque 92 de esas parejas, más de la mitad, unen actores de grupos distintos, por eso hay tantos arcos grises y el ecosistema está tan entrelazado. Mario Casas es el centro de la red, con 10 títulos y 18 compañeros distintos, seguido de Carmen Machi con 9 títulos y 15 compañeros, y las parejas que más se repiten son Blanca Suárez con Carmen Machi, Blanca Suárez con Mario Casas y Francesc Orella con Marta Etura, con tres títulos cada una.

## Datos

El catálogo de Netflix de 2021 viene de Netflix Titles a través de TidyTuesday del 20 de abril de 2021. Me quedé con los 193 títulos que tienen a España entre sus países de producción y reparto informado, 142 películas y 51 series, separé el reparto en actores y conté las parejas que coinciden en un mismo título.

## Limitaciones

- El catálogo es de 2021 y no incluye producciones más recientes.
- Solo entran los actores con cinco o más títulos, la red completa es mucho mayor.
- Los grupos dependen del algoritmo y de la semilla, otra semilla puede mover algún actor de grupo.
- El reparto de Netflix suele listar solo a los actores principales.

## Lo que aprendí

- Un diagrama de arcos se puede dibujar a mano con semicírculos y `geom_path()`, sin depender de ggraph.
- `igraph::cluster_louvain()` encuentra comunidades en una red usando el peso de cada relación.
- Que haya más arcos entre grupos que dentro de ellos también es un hallazgo, dice que el ecosistema es muy abierto.

## Difusión

Pendiente
