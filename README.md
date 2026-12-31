# Barloa: la noche del lomo

Juego 3D en primera persona sobre una lomitería mendocina. Se juega en el navegador, en el celu o en la compu: https://fedehenz.github.io/barloa/

Es un homenaje hecho por un hincha de los lomos. No es oficial del local, ni de los clubes o instituciones que aparecen.

## Cómo está hecho

- `index.html`: todo el juego (Three.js r128, sin compilar nada).
- `supabase/ranking.sql`: la tabla del ranking y sus reglas.

## Música

Los cinco temas están en `musica/` y los hizo Federico con Suno. Para cambiar uno, reemplazá el MP3 con el mismo nombre. Si un archivo falta, suena una versión generada por código.

## Ranking

La clave que aparece en el código es pública a propósito: solo permite leer el ranking y sumar puntajes posibles. Para borrar un nombre o un puntaje, entrá a la tabla `puntajes` en Supabase.
