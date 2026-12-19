---
title: Cómo funciona por dentro
nav_order: 8
---

# Cómo funciona por dentro

Esta página es para quien quiera cambiar algo que no está en las demás. Para el uso normal no hace falta.

## De los ficheros al PDF

`source.tex` es el documento principal. Carga los paquetes, las macros (`cancionero.sty`) y el estilo general (`style.tex`), y después incluye tres partes: `frontmatter.tex` (agradecimientos), `mainmatter.tex` (índices y listados) y `backmatter.tex` (textos del final).

`make` hace lo siguiente para cada versión:

1. **Compila** con XeLaTeX. Durante la compilación, `songs` apunta en ficheros `.sxd` qué canciones hay y en qué página.
2. **Genera los índices** con `scripts/songidx.lua`, que convierte cada `.sxd` en un `.sbx` ya ordenado.
3. **Repite** los dos pasos. En la primera pasada todavía no hay índice; cuando aparece ocupa varias páginas y desplaza las canciones, así que los números de página hay que calcularlos otra vez.
4. **Compila una última vez** con los índices definitivos.

Después, en la versión con acordes, `scripts/layout_script.py` coloca las imágenes sobre `build/source.pdf` y guarda el resultado como `cancionero.pdf`.

Todo lo intermedio queda en `build/`, que no se sube al repositorio.

## La versión sin acordes

No hay dos cancioneros. `make lyrics` compila el mismo `source.tex`, pero definiendo antes `\lyricsonly`. Si `source.tex` la encuentra definida, desactiva los acordes con `\chordsoff`.

Dentro de una canción se puede saber en qué versión se está con `\ifchorded ... \else ... \fi`.

## cancionero.sty

Reúne lo que no trae el paquete `songs`:

- Los **parámetros propios** (`\songfont`, `\chordformat`, `\plainversesep`...) con su valor por defecto. No se cambian aquí, sino en `content/styles/`.
- Los bloques **`\beginplainverse`** y **`\beginplainchorus`**, que desactivan los acordes y al terminar los dejan como estaban.
- El ajuste de los **enlaces del índice** y de la **separación entre columnas**, que cambian el comportamiento interno de `songs`.
- El contador **`lastValue`**, con el que la numeración continúa de un listado a otro.

### Recuperar los acordes en mitad de un bloque sin acordes

A veces una estrofa repite la música salvo en un verso. Dentro de un bloque `plain` se pueden reactivar los acordes desde una línea:

```text
\beginplainverse
    Un verso sin acordes
    \ifchordedbeforeplain\chordson\fi
    Otro verso \[Do]con acordes
\endplainverse
```

Se escribe así, y no con `\chordson` a secas, para que no aparezcan acordes en la versión que no los lleva.

## El índice y las tildes

`scripts/songidx.lua` es el programa de índices del paquete `songs` con un cambio: al ordenar, las vocales con tilde cuentan como si no la llevaran. Sin él, "Él vendrá y te salvará" tendría su propio apartado "É" en lugar de ir en la E. El cambio está señalado en el fichero como `LOCAL PATCH`.

Por eso se usa esta copia y no la que instala LaTeX. Si algún día se actualiza, hay que volver a aplicarlo.

## Los nombres de las canciones

El prefijo de cada fichero son los siete primeros caracteres del SHA-1 de su contenido en el momento de crearlo. Solo sirve para identificar la canción y evitar que dos con el mismo título choquen: ningún programa lo comprueba, y no se recalcula al editarla.

## Esta documentación

Son los ficheros `.md` de la carpeta `docs/`. Se pueden leer directamente en GitHub, y GitHub Pages los convierte en una web con la configuración de `docs/_config.yml`. Para cambiar una página basta con editar su fichero.

## Manual de songs

El [manual del paquete](songs.pdf) está en inglés. Las secciones más útiles son:

| Sección | Contenido |
|---|---|
| 5. Songs | Todo lo que se puede escribir en una canción |
| 7. Automatic Transposition | Cambios de tono y nombres de las notas |
| 10. Indexes | Los índices |
| 11. Customizing the Book | Los parámetros de aspecto |
