# Barloa: la noche del lomo

Juego 3D en primera persona sobre una lomitería mendocina. Se juega en el navegador, en el celu o en la compu: https://fedehenz.github.io/barloa/

Es un homenaje hecho por un hincha de los lomos. No es oficial del local, ni de los clubes o instituciones que aparecen.

## Cómo está hecho

- `index.html`: todo el juego (Three.js r128, sin compilar nada).
- `supabase/ranking.sql`: las tablas del ranking y de las partidas jugadas, con sus reglas.

## Las noches

Están en la lista `N` de `index.html`: catorce noches y una trasnoche sin fin. Cada una tiene su meta de lomos (`g`), la paciencia de la gente (`p`), y en qué segundo cae cada lío: banda `b`, hinchada `h`, móvil de TV `c`, municipal `m`, boxeador `x`, Zonda `z`, apagón `a` y temblor `tb`.

## Música

Los cinco temas están en `musica/` y los hizo Federico con Suno. Para cambiar uno, reemplazá el MP3 con el mismo nombre. Si un archivo falta, suena una versión generada por código.

## Voces

Las frases están en `voces/`. La lista `VOZ` de `index.html` tiene, para cada momento, el archivo, su duración y el texto del cartel. Si hay varias, el juego elige una.

## Ranking

La clave que aparece en el código es pública a propósito: solo permite leer el ranking y sumar puntajes posibles. Para borrar un nombre o un puntaje, entrá a la tabla `puntajes` en Supabase. En `partidas` queda una fila por cada noche que alguien empezó.
