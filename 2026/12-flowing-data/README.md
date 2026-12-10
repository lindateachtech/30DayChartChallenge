# Día 12 - FlowingData Theme

<img src="grafico.png" alt="Beeswarm al estilo FlowingData con los días que pasaron en un refugio de Long Beach gatos negros y de color" width="350"/> <br>

## Pregunta

¿Tardan más los gatos negros en salir del refugio?

## Gráfico

Un beeswarm coloca un punto por cada observación sobre su valor y aparta hacia los lados los que coinciden, así que el ancho del enjambre muestra dónde se concentran los datos sin perder cada caso. Lo hice imitando el estilo de FlowingData, el blog de Nathan Yau, con fondo claro, pocos colores, cuadrícula suave y el texto justo para leerlo sin leyendas largas.

Los gatos negros pasaron una mediana de 35 días en el refugio y los de otros colores 31, una diferencia de solo 4 días, y las dos nubes tienen casi la misma forma, la mitad central va de 16 a 72 días en los negros y de 15 a 64 en el resto. Donde más se nota es en la cola, el 4,6 % de los gatos negros pasó más de 200 días frente al 3,8 % del resto, y el caso más largo es un gato negro con 1.082 días, casi tres años.

## Datos

Los datos vienen de `modeldata::cat_adoption` a través de Rdatasets, con 2.257 gatos del refugio de Long Beach en California. Me quedé con los 1.434 que salieron adoptados o volvieron con su dueño, y separé a los negros del resto con la variable de color del pelaje.

## Limitaciones

- La documentación no dice la unidad del tiempo, deduzco que son días porque el mínimo es 8.
- La salida incluye la adopción y la vuelta con su dueño, no solo la adopción.
- Dejé fuera los 823 gatos trasladados a otro refugio o fallecidos.
- Un gato puede tener varios colores, cuento como negro a cualquiera que tenga el negro marcado.

## Lo que aprendí

- `vipor::offsetX()` calcula la posición del enjambre y permite estrecharlo con `width`.
- No conocía el beeswarm, conocía el dot plot y el violín, y me pareció muy interesante porque junta lo mejor de los dos, se ve la forma de la distribución como en un violín pero sin perder cada punto como en un dot plot.

## Difusión

Pendiente
