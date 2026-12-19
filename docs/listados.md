---
title: Listados
nav_order: 4
---

# Listados

El cancionero se divide en listados. Cada uno tiene tres piezas: las canciones que lleva, su estilo y un bloque en `content/mainmatter.tex` que lo coloca en el libro.

| Listado | Canciones (`content/songlists/`) | Estilo (`content/styles/`) | Índice |
|---|---|---|---|
| General | `list_general.tex` | `style_general.tex` | Canciones |
| Misa | `list_mass.tex` | `style_mass.tex` | Canciones |
| Pascua | `list_easter.tex` | `style_easter.tex` | Canciones |
| Gabriel | `list_gabriel.tex` | `style_gabriel.tex` | Canciones |
| María | `list_mary.tex` | `style_mary.tex` | Canciones |
| Navidad | `list_xmas.tex` | `style_xmas.tex` | Canciones |
| Aclamaciones | `list_worships.tex` | `style_worships.tex` | Aclamaciones |

Para cambiar qué canciones lleva un listado solo se toca su fichero `list_`. Está explicado en [Canciones](canciones.md).

## Cómo es un bloque

En `content/mainmatter.tex` hay un bloque por listado, en el mismo orden en que salen en el libro:

```latex
% Songlist: Misa
\begin{songs}{canciones}
    % Start the numbering of songs from "\thelastValue" counter value
    \setcounter{songnum}{\thelastValue}
    % First separate page to include on it an image to present the new songlist
    \part{Misa}
    % Overrides of style.tex for this list
    \input{content/styles/style_mass.tex}
    % Include the ordered list of songs
    \input{content/songlists/list_mass.tex}
    % Record which was songs' last number to start from there in the next songlist
    \setcounter{lastValue}{\thesongnum}
\end{songs}
```

| Línea | Qué hace |
|---|---|
| `\begin{songs}{canciones}` | Empieza el listado y dice en qué índice salen sus canciones |
| `\setcounter{songnum}{\thelastValue}` | **Continúa la numeración** donde la dejó el listado anterior |
| `\part{Misa}` | Crea la página de portada, con el nombre del listado |
| `\input{...style_mass.tex}` | Aplica el estilo propio del listado |
| `\input{...list_mass.tex}` | Incluye las canciones |
| `\setcounter{lastValue}{\thesongnum}` | **Guarda la numeración** para el listado siguiente |

## La numeración

Las canciones se numeran seguidas de un listado a otro. De eso se encargan las dos líneas `\setcounter`, y hay una sola regla:

> **Todos los bloques llevan la línea que continúa la numeración, menos el primero.** Todos llevan la línea que la guarda.

Si el número de alguna canción no cuadra, casi seguro que es por esto:

| Qué pasa | Por qué |
|---|---|
| El cancionero empieza en la canción 0 | El primer bloque tiene la línea `\setcounter{songnum}{\thelastValue}`. Bórrala |
| Un listado vuelve a empezar en la 1 | A ese bloque le falta esa misma línea. Añádela |
| Un listado repite los números del anterior | Al bloque anterior le falta `\setcounter{lastValue}{\thesongnum}` |

Las aclamaciones van aparte: tienen su propio índice y se numeran A1, A2, A3... Por eso su bloque no lleva ninguna de las dos líneas.

## Crear un listado

Por ejemplo, uno de Adviento justo antes de Navidad.

**1. Crea el fichero de canciones**, `content/songlists/list_advent.tex`, con una línea por canción:

```latex
\input{./content/songs/1234567_Canción_de_ejemplo.tex}
```

**2. Crea el fichero de estilo**, `content/styles/style_advent.tex`. Puedes copiar otro `style_` que no cambie nada, como `style_xmas.tex`, y poner el nombre nuevo en la cabecera. Hace falta aunque el listado no tenga estilo propio.

**3. Añade el bloque** en `content/mainmatter.tex`, antes del de Navidad. Copia el de Navidad y cambia el nombre y los dos ficheros:

```latex
% Songlist: Adviento
\begin{songs}{canciones}
    \setcounter{songnum}{\thelastValue}
    \part{Adviento}
    \input{content/styles/style_advent.tex}
    \input{content/songlists/list_advent.tex}
    \setcounter{lastValue}{\thesongnum}
\end{songs}
```

**4. Genera el PDF** con `make chords` y comprueba que la numeración sigue bien en el listado nuevo y en el siguiente.

**5. Ponle portada.** Sin imagen, la portada es una página con el nombre del listado. Para ponerle una, mira [Imágenes](maquetado.md#portadas). El listado nuevo también desplaza las imágenes que van detrás.

## Quitar un listado

Borra su bloque de `content/mainmatter.tex`, o pon un `%` delante de cada línea. Los demás se renumeran solos.

Si era el primero, quita también la línea `\setcounter{songnum}{\thelastValue}` del que pasa a ser el primero.

## Cambiar el orden

Mueve el bloque entero a su nuevo sitio.

Si cambia cuál es el primero, hay que tocar dos bloques: quita `\setcounter{songnum}{\thelastValue}` del que ahora va primero y ponla en el que antes lo era, justo después de `\begin{songs}{canciones}`.

## Un listado con su propio índice

Como las aclamaciones. Siguiendo con el ejemplo de Adviento, después de crear el listado:

**1.** En `source.tex`, declara el índice junto a los otros dos:

```latex
\newindex{adviento}{advientoindexfile}
```

**2.** En el `Makefile`, añade su fichero a la lista:

```make
INDEXES := cancionesindexfile aclamacionesindexfile advientoindexfile
```

**3.** En `content/styles/style.tex`, di qué se imprime junto a cada título, igual que en los otros dos:

```latex
\indexsongsas{adviento}{\thesongnum\ (Pag.\ \thepage)}
```

**4.** Al principio de `content/mainmatter.tex`, imprime el índice:

```latex
\showindex[2]{\songindexformat Índice de Adviento}{adviento}
```

**5.** En el bloque del listado, usa el índice nuevo, quita las dos líneas `\setcounter` y elige cómo se numera. Aquí, V1, V2, V3...:

```latex
% Songlist: Adviento
\begin{songs}{adviento}
    \part{Adviento}
    \renewcommand{\thesongnum}{V\arabic{songnum}}
    \input{content/styles/style_advent.tex}
    \input{content/songlists/list_advent.tex}
\end{songs}
```

Para compilar desde VS Code hay que añadir además el índice en tu `.vscode/settings.json` ([cómo se crea](instalacion.md#trabajar-con-vs-code)): copia el bloque `aclamaciones` de `tools` con el nombre del índice nuevo y añade ese nombre a la receta.
