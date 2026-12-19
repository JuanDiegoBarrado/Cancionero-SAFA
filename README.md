<div align="center">

# Cancionero Pastoral SAFA

**Casi 300 canciones para eucaristías, celebraciones, convivencias y campamentos de la familia SAFA**

[![Documentación](https://img.shields.io/badge/Documentaci%C3%B3n-web-1f6feb?logo=readthedocs&logoColor=white)](https://juandiegobarrado.github.io/Cancionero-SAFA/)
[![LaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX-008080?logo=latex&logoColor=white)](https://juandiegobarrado.github.io/Cancionero-SAFA/instalacion.html)
[![Python](https://img.shields.io/badge/Python-3-3776AB?logo=python&logoColor=white)](https://juandiegobarrado.github.io/Cancionero-SAFA/maquetado.html)
[![Licencia](https://img.shields.io/badge/Licencia-GPL%20v3-blue)](LICENSE)
[![Último cambio](https://img.shields.io/github/last-commit/JuanDiegoBarrado/Cancionero-SAFA/main?label=%C3%9Altimo%20cambio)](https://github.com/JuanDiegoBarrado/Cancionero-SAFA/commits/main)

[Generar el cancionero](#generar-el-cancionero) · [Tareas habituales](#tareas-habituales) · [Documentación](https://juandiegobarrado.github.io/Cancionero-SAFA/) · [Proponer cambios](#proponer-cambios)

![Portada, índice, una página de canciones y la portada de un listado](docs/img/paginas.png)

</div>

Está escrito en LaTeX con el paquete [songs](https://songs.sourceforge.net) y pensado para que cualquiera de la pastoral pueda mantenerlo: cada canción, cada listado y cada estilo está en su propio fichero, así que para cambiar algo casi siempre basta con tocar un solo sitio.

De los mismos ficheros salen dos versiones:

| Versión | Fichero que se genera |
|---|---|
| Con acordes e imágenes | `cancionero.pdf` |
| Sin acordes, solo la letra | `cancionero_sin_acordes.pdf` |

Los PDF no se guardan en el repositorio: hay que generarlos.

## Generar el cancionero

Hace falta una distribución de LaTeX, `make`, Perl y Python con PyMuPDF. En [Instalación](docs/instalacion.md) está explicado paso a paso.

```bash
git clone https://github.com/JuanDiegoBarrado/Cancionero-SAFA.git
cd Cancionero-SAFA
make
```

En Windows se ejecuta desde Git Bash, y el comando suele llamarse `gmake` o `mingw32-make` en lugar de `make`. La primera vez puede tardar unos minutos.

| Comando | Qué hace |
|---|---|
| `make` | Genera las dos versiones completas |
| `make chords` | Solo la versión con acordes, sin imágenes (`build/source.pdf`) |
| `make layout` | La versión con acordes e imágenes |
| `make lyrics` | Solo la versión sin acordes |
| `make clean` | Borra todo lo generado |

## Tareas habituales

**Corregir una canción.** Edita su fichero en `content/songs/` y vuelve a generar el PDF.

**Añadir una canción.** Crea su fichero en `content/songs/` y añade una línea en el listado donde deba salir, dentro de `content/songlists/`. [Más detalles](docs/canciones.md#añadir-una-canción)

**Quitar una canción.** Borra su línea del listado. [Más detalles](docs/canciones.md#quitar-una-canción)

**Cambiar el orden de las canciones.** Cambia el orden de las líneas del listado. El índice alfabético se actualiza solo.

**Crear, quitar o mover un listado.** Edita los bloques de `content/mainmatter.tex`. [Más detalles](docs/listados.md)

**Cambiar colores, letra o espacios.** Edita `content/styles/style.tex` para todo el cancionero, o `content/styles/style_<lista>.tex` para un solo listado. [Más detalles](docs/estilo.md)

**Colocar las imágenes.** Edita `layout/locations.json` y ejecuta `make layout`. [Más detalles](docs/maquetado.md)

> [!WARNING]
> Las imágenes están colocadas a mano en los huecos que dejan las canciones. Si un cambio mueve las canciones, hay que revisar el maquetado a partir de esa página.

## Qué hay en cada sitio

```text
├── source.tex               Documento principal: paquetes, título, papel y tamaño de letra base
├── cancionero.sty           Macros propias del cancionero
├── Makefile                 Órdenes para generar los PDF
├── content/
│   ├── songs/               Una canción por fichero
│   ├── songlists/           Qué canciones lleva cada listado y en qué orden
│   ├── styles/              Aspecto: style.tex (general) y style_<lista>.tex (cada listado)
│   ├── mainmatter.tex       Índices y listados, en el orden en que salen
│   ├── frontmatter.tex      Agradecimientos del principio
│   └── backmatter.tex       Textos del final
├── layout/
│   ├── images/              Portadas e imágenes
│   └── locations.json       Página, posición y tamaño de cada imagen
├── scripts/                 Generación de los índices y colocación de las imágenes
├── docs/                    Documentación
└── LICENSE                  Licencia del código (GPL v3)
```

## Documentación

Se puede leer en la [web del cancionero](https://juandiegobarrado.github.io/Cancionero-SAFA/), con menú y buscador, o aquí mismo:

- [Instalación](docs/instalacion.md): qué instalar y cómo generar los PDF, también desde VS Code.
- [Canciones](docs/canciones.md): añadir, quitar y escribir canciones.
- [Listados](docs/listados.md): crear, quitar y reordenar listados.
- [Estilo](docs/estilo.md): qué parámetro cambia cada cosa.
- [Imágenes](docs/maquetado.md): portadas e imágenes de relleno.
- [Problemas frecuentes](docs/problemas.md): errores típicos y cómo arreglarlos.
- [Cómo funciona por dentro](docs/funcionamiento.md): para quien quiera tocar algo más.

## Proponer cambios

Si falta una canción o hay algo mal, abre un [issue](https://github.com/JuanDiegoBarrado/Cancionero-SAFA/issues) o escribe al correo que aparece en las últimas páginas del cancionero.

## Licencia

El código y la documentación de este repositorio (los ficheros de LaTeX que dan forma al cancionero, los scripts, el `Makefile` y `docs/`) se publican bajo la [licencia GPL, versión 3](LICENSE) o posterior: puedes usarlos, modificarlos y compartirlos, siempre que lo que distribuyas a partir de ellos mantenga la misma licencia.

Esta licencia **no cubre** las canciones (`content/songs/`) ni las imágenes (`layout/images/`, también cuando aparecen en las capturas de la documentación). Los derechos son de sus autores, y se incluyen aquí solo para el uso de la pastoral.

`scripts/songidx.lua` es una versión modificada del programa del mismo nombre del paquete [songs](https://songs.sourceforge.net), de Kevin W. Hamlen, publicado bajo la GPL, versión 2 o posterior. `docs/songs.pdf` es el manual de ese paquete.
