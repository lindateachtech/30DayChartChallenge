# Día 15 - Correlation

<img src="grafico.png" alt="Dispersión en escala logarítmica del presupuesto frente a la taquilla mundial de 60 películas basadas en videojuegos" width="350"/> <br>

## Pregunta

¿Recaudan más las películas de videojuegos que cuestan más?

## Gráfico

Un diagrama de dispersión coloca cada caso según dos variables, y la forma de la nube muestra si se mueven juntas, aquí con los dos ejes en escala logarítmica porque los valores van de menos de un millón a más de mil. La línea negra es la tendencia y la banda gris su incertidumbre, más ancha donde hay pocas películas.

La relación es clara, la correlación de Spearman entre presupuesto y taquilla es de 0,69 y las películas más caras tienden a recaudar más. Super Mario Bros. Movie costó 100 millones y recaudó 1.361, Resident Evil The Final Chapter costó 40 y recaudó 312, y Pokémon The First Movie multiplicó por más de 30 sus 5 millones, mientras que 17 de las 60 no recuperaron lo invertido.

## Datos

Las 60 películas basadas en videojuegos estrenadas en cines con presupuesto y taquilla mundial en dólares, de Films Based on Video Games a través de TidyTuesday del 9 de junio de 2026.

## Limitaciones

- Que estén relacionados no significa que gastar más cause más taquilla, las sagas famosas tienen a la vez más presupuesto y más público.

## Lo que aprendí

- Para comparar correlaciones hay que usar la misma medida, con Pearson y Spearman la nota de la crítica daba resultados muy distintos.

## Difusión

Pendiente
