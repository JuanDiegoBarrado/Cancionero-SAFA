---
title: Canciones
nav_order: 3
---

# Canciones

Cada canción es un fichero de `content/songs/`, y sale en el cancionero si algún listado de `content/songlists/` la incluye.

## Añadir una canción

**1. Crea el fichero.** En `content/songs/`, con el título como nombre y guiones bajos en lugar de espacios; por ejemplo, `Canción_de_ejemplo.tex`. Puedes partir de esta plantilla:

```text
\beginsong{Canción de ejemplo}[by={Coro de la SAFA}]
    \beginverse
        \[Do]Esta es la primera es\[Sol]trofa,
        \[Lam]con sus acordes en\[Fa]cima.
    \endverse

    \beginchorus
        \[Do]Y este es el estri\[Sol]billo,
        que se \[Fa]canta varias \[Do]veces. (bis)
    \endchorus

    \beginplainverse
        La segunda estrofa se canta igual,
        así que no repite los acordes.
    \endplainverse
\endsong
```

**2. Ponle el prefijo.** Los nombres de fichero empiezan por siete caracteres que identifican la canción, como en `013ceee_Siempre_imaginé.tex`. Son el principio del SHA-1 del contenido del fichero. Desde Git Bash, en la carpeta del cancionero:

```bash
cd content/songs
f="Canción_de_ejemplo.tex"
mv "$f" "$(sha1sum "$f" | cut -c1-7)_$f"
ls *"$f"
cd ../..
```

La orden `ls` muestra el nombre definitivo. El prefijo se calcula una sola vez: si después corriges la canción, el nombre no se cambia.

**3. Añádela a un listado.** Abre el listado donde deba salir, por ejemplo `content/songlists/list_general.tex`, y añade una línea con el nombre completo del fichero en la posición que quieras:

```latex
\input{./content/songs/1234567_Canción_de_ejemplo.tex}
```

La posición de la línea decide el número y la página de la canción. El índice alfabético se ordena solo.

**4. Genera el PDF** con `make chords` y revisa cómo ha quedado en `build/source.pdf`.

**5. Revisa las imágenes.** La canción nueva empuja a las que van detrás, así que habrá que [recolocar las imágenes](maquetado.md#después-de-cambiar-canciones) a partir de esa página.

## Quitar una canción

Borra su línea del listado. Si puede volver a hacer falta, deja el fichero en `content/songs/`: mientras ningún listado lo incluya, no sale.

Para quitarla solo por un tiempo, pon un `%` al principio de la línea:

```latex
% \input{./content/songs/1234567_Canción_de_ejemplo.tex}
```

Después hay que [revisar las imágenes](maquetado.md#después-de-cambiar-canciones).

## Cabecera de la canción

```latex
\beginsong{Título}[by={Autor}]
```

| Para... | Se escribe |
|---|---|
| Una canción sin autor | `\beginsong{Título}[]` |
| Indicar el autor | `\beginsong{Título}[by={Autor}]` |
| Un segundo título, que sale debajo entre paréntesis | `\beginsong{Título \\ Otro título}[]` |
| Que el índice la recoja además con otro nombre | `\beginsong{Título}[ititle={Otro nombre}]` |

## Estrofas y estribillos

| Bloque | Cómo sale |
|---|---|
| `\beginverse` ... `\endverse` | Estrofa con acordes |
| `\beginchorus` ... `\endchorus` | Estribillo, en negrita, con acordes |
| `\beginplainverse` ... `\endplainverse` | Estrofa sin acordes |
| `\beginplainchorus` ... `\endplainchorus` | Estribillo sin acordes |

Cada línea del fichero es una línea en el cancionero. Si no cabe en la columna, se parte sola.

Los bloques `plain` sirven para las estrofas que repiten la música de otra. No imprimen acordes aunque estén escritos, y dejan el espacio justo para que no queden pegadas al bloque anterior.

Las repeticiones se escriben como texto al final de la línea: `(bis)`, `(3)`...

## Acordes

El acorde va entre `\[` y `]`, justo antes de la sílaba en la que suena:

```text
Esta es la primera es\[Sol]trofa
```

| Para... | Se escribe |
|---|---|
| Sostenido | `\[Fa#m]` |
| Bemol | `\[Sib]`, o `\[Si&]` para que salga con el símbolo ♭ |
| Acorde con otro bajo | `\[La/Do#]` |
| Varios acordes seguidos | `\[Do Sol Lam]` |

**El espacio, siempre antes del acorde.** Cuando el acorde cae al empezar una palabra, el espacio va delante:

```text
calma con su voz \[Mim]mi tempestad      % bien
calma con su voz\[Mim] mi tempestad      % mal
```

Con la segunda forma, la versión sin acordes junta las dos palabras: "vozmi".

### Cejilla, intros y partes instrumentales

La cejilla se indica con `\capo`. Las intros y las partes instrumentales se ponen en su propia estrofa, entre `\ifchorded` y `\fi`:

```text
\beginsong{Canción de ejemplo \\ Otro nombre}[by={Coro de la SAFA}]
    \capo{2}

    \ifchorded
    \beginverse
        {\nolyrics Intro: \[Do] \[Sol] \[Lam] \[Fa]}
    \endverse
    \fi

    \beginverse
        \[Do]Esta es la primera es\[Sol]trofa,
        ...
```

- `\capo{2}` imprime "Cejilla: 2", solo en la versión con acordes.
- `\ifchorded` y `\fi` hacen que lo que hay entre ellos salga solo en la versión con acordes. Sin ellos, en la otra versión quedaría la palabra "Intro" suelta o una estrofa vacía.
- `\nolyrics` hace que los acordes salgan en la misma línea que el texto en lugar de por encima; las llaves que lo rodean indican hasta dónde llega.

El resultado, en las dos versiones:

![La misma canción con y sin acordes](img/ejemplo-cancion.png)

### Canciones en cifrado americano

Si copias una canción con los acordes en cifrado americano (C, D, E...), no hace falta traducirlos a mano. Añade esta línea después de `\beginsong`:

```text
\beginsong{Canción de ejemplo}[]
    \notenamesin{A}{B}{C}{D}{E}{F}{G}
    \beginverse
        \[C]Esta es la primera es\[G]trofa,
        \[Am]con sus acordes en\[F#m]cima.
    \endverse
\endsong
```

En el PDF saldrán Do, Sol, Lam y Fa#m. Solo afecta a esa canción.

### Cambiar de tono

`\transpose{2}` sube dos semitonos los acordes que van detrás, y con un número negativo los baja. **Solo funciona en las canciones escritas en cifrado americano** con la línea anterior. Con los acordes en español (Do, Re, Mi...) no hace nada: hay que escribir directamente los acordes del tono nuevo.

## Caracteres especiales

Algunos caracteres tienen un significado propio en LaTeX. Para que salgan en la letra de una canción hay que escribirlos así:

| Carácter | Se escribe |
|---|---|
| `%` | `\%` |
| `&` | `\&` |
| `#` | `\#` |
| `_` | `\_` |
| `$` | `\$` |
| `{` `}` | `\{` `\}` |

Todo lo que va detrás de un `%` sin barra es un comentario y no se imprime.

## Para saber más

El paquete `songs` permite mucho más: ecos, notas para los músicos, compases, diagramas de acordes... Está todo en su [manual](songs.pdf) (en inglés), sobre todo en la sección 5.
