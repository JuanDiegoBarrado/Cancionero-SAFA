---
title: Estilo
nav_order: 5
---

# Estilo

Todo lo visual se cambia en la carpeta `content/styles/`:

- **`style.tex`** vale para todo el cancionero.
- **`style_<lista>.tex`** vale para un solo listado, y manda sobre el general. Ahí se escribe únicamente lo que cambie.

Cada parámetro tiene encima un comentario que explica qué hace. Esta página sirve para saber cuál hay que buscar.

> **Solo los cambios de color dejan las canciones donde estaban.** Cambiar la letra, los tamaños o los espacios puede moverlas, y entonces hay que [revisar las imágenes](maquetado.md#después-de-cambiar-canciones).

## Qué parámetro cambia cada cosa

![Una canción con el nombre del parámetro que controla cada parte](img/parametros-estilo.png)

### Letra y color

| Parámetro | Qué cambia |
|---|---|
| `\songfont` | Tipo de letra de las canciones y los acordes |
| `\lyricfont` | Formato de la letra de las canciones |
| `\chorusfont` | Formato de los estribillos |
| `\chordformat` | Formato de los acordes |
| `\songtitleformat` | Formato del título de cada canción |
| `\songindexformat`, `\worshipindexformat` | Formato del título de cada índice |
| `\idxtitlefont`, `\idxrefsfont` | Letra de las entradas del índice: el título, y el número con la página |
| `\hypersetup` | Color de los enlaces |

### Espacios

| Parámetro | Qué cambia |
|---|---|
| `\versesep` | Espacio entre estrofas y estribillos |
| `\plainversesep` | Espacio extra antes de los bloques sin acordes |
| `\baselineadj` | Espacio entre un verso y el siguiente |
| `\clineparams` | Espacio entre los acordes y su verso |
| `\geometry` | Márgenes de la página |

### Disposición

| Parámetro | Qué cambia |
|---|---|
| `\songcolumns` | Número de columnas |
| `\columnsep`, `\songcolumnsep` | Separación entre columnas |
| `\songpos` | Si una canción puede partirse entre columnas o páginas |
| `\cbarwidth` | Línea vertical a la izquierda de los estribillos |
| `\sbarheight` | Línea horizontal entre canciones |
| `\makeprelude` | Cabecera completa de la canción: título, autor y línea |

El tamaño del papel y el tamaño de letra base no están aquí, sino en la primera línea de `source.tex`.

## Los parámetros de formato

`\songtitleformat`, `\chordformat`, `\lyricfont`, `\chorusfont` y los de los índices funcionan igual: entre las llaves se ponen, seguidos, todos los comandos de formato que se quieran.

```latex
\renewcommand{\chordformat}{\color{Blue}\songfont\small}
```

| Tipo | Comandos |
|---|---|
| Letra | `\songfont`, `\bfseries` (negrita), `\itshape` (cursiva), `\scshape` (versalitas) |
| Tamaño, de menor a mayor | `\tiny`, `\scriptsize`, `\footnotesize`, `\small`, `\normalsize`, `\large`, `\Large`, `\LARGE`, `\huge`, `\Huge` |
| Color | `\color{Blue}`, `\color{Mahogany}`, `\color{ForestGreen}`, `\color{Black}`... |

Los nombres de los colores son los 68 de la lista *dvipsnames*, que está en la [documentación de xcolor](https://ctan.org/pkg/xcolor). Distinguen mayúsculas y minúsculas.

## Recetas

**Acordes en verde y negrita:**

```latex
\renewcommand{\chordformat}{\color{ForestGreen}\songfont\small\bfseries}
```

**Otro tipo de letra para todas las canciones.** Vale cualquiera que esté instalada en el ordenador:

```latex
\setfontfamily\songfont{Georgia}
```

**Estribillos con la misma letra que las estrofas**, pero en negrita:

```latex
\renewcommand{\chorusfont}{\songfont\bfseries}
```

**Canciones más compactas:**

```latex
\versesep=10pt
\baselineadj=+3pt plus 1pt minus 0pt
```

**Una línea a la izquierda de los estribillos:**

```latex
\setlength{\cbarwidth}{1pt}
```

**Una sola columna:**

```latex
\songcolumns{1}
```

**Letra más grande en todo el libro.** En la primera línea de `source.tex`, cambia `10pt` por `11pt` o `12pt`:

```latex
\documentclass[12pt,a4paper,openright]{book}
```

En `style.tex`, cambia el valor donde ya está escrito el parámetro en lugar de añadir otra línea. Así cada cosa aparece una sola vez.

## Cambiar solo un listado

Escribe el parámetro en el `style_<lista>.tex` de ese listado. Por ejemplo, las aclamaciones llevan los títulos en rojo porque en `style_worships.tex` pone:

```latex
\renewcommand{\songtitleformat}{\Large\bfseries\color{Mahogany}}
```

Los parámetros de formato se sustituyen enteros. Aunque solo cambie el color, hay que repetir también el tamaño y la negrita.

Por listado se pueden cambiar la letra, los colores, los espacios entre versos y estrofas, las líneas y el número de columnas. Los márgenes, los enlaces y los índices son comunes a todo el libro y solo se cambian en `style.tex`.

## Ir más allá

Los parámetros que no son propios del cancionero vienen del paquete `songs`. Su [manual](songs.pdf) (en inglés) los explica todos en la sección 11, *Customizing the Book*.
