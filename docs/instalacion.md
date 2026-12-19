---
title: Instalación
nav_order: 2
---

# Instalación y generación del PDF

## Qué hace falta

| Programa | Para qué |
|---|---|
| MiKTeX o TeX Live | Compilar el cancionero (XeLaTeX, latexmk y texlua) |
| Perl | Lo necesita latexmk |
| `make` | Ejecutar todos los pasos con una sola orden |
| Python 3 con PyMuPDF | Colocar las imágenes |
| La letra Arial | Es la que usan las canciones |

### Windows

Abre PowerShell y ejecuta:

```powershell
winget install Git.Git
winget install MiKTeX.MiKTeX
winget install StrawberryPerl.StrawberryPerl
winget install Python.Python.3.13
```

Strawberry Perl ya trae `make`, con el nombre `gmake`.

Después:

1. Abre **MiKTeX Console** y, en *Settings*, elige que los paquetes que falten se instalen siempre (*Always*). Así se descargan solos la primera vez.
2. Abre **Git Bash** (no PowerShell) e instala PyMuPDF:

   ```bash
   python -m pip install pymupdf
   ```

A partir de aquí, todas las órdenes se ejecutan en Git Bash, y donde esta documentación dice `make` hay que escribir `gmake`.

### Linux y macOS

Estos pasos son orientativos: el procedimiento completo solo se ha comprobado en Windows.

En Debian o Ubuntu:

```bash
sudo apt install texlive-full make python3-venv
python3 -m venv ~/.venv-cancionero
source ~/.venv-cancionero/bin/activate
pip install pymupdf
```

En macOS, instala [MacTeX](https://www.tug.org/mactex/) y las herramientas de línea de comandos (`xcode-select --install`), y PyMuPDF de la misma forma, en un entorno de Python.

Linux no suele traer Arial. Se puede instalar, o usar Liberation Sans, que ocupa exactamente lo mismo y por tanto no descoloca nada. Se cambia en `content/styles/style.tex`:

```latex
\setfontfamily\songfont{Liberation Sans}
```

## Generar el PDF

```bash
git clone https://github.com/JuanDiegoBarrado/Cancionero-SAFA.git
cd Cancionero-SAFA
make
```

La primera vez puede tardar unos minutos. Después solo se rehace lo necesario, y si no ha cambiado nada no se hace nada. Con `make -j2` se compilan las dos versiones a la vez y se tarda menos.

| Comando | Qué genera |
|---|---|
| `make` | `cancionero.pdf` y `cancionero_sin_acordes.pdf` |
| `make chords` | `build/source.pdf`: con acordes y sin imágenes. Es lo más cómodo mientras se editan canciones |
| `make layout` | `cancionero.pdf`: con acordes e imágenes |
| `make lyrics` | `cancionero_sin_acordes.pdf` |
| `make clean` | Nada: borra todo lo generado |

Si algo va raro, `make clean` y después `make` lo rehace todo desde cero.

Cierra los PDF antes de volver a generarlos si los tienes abiertos en un programa que los bloquee, como Acrobat.

## Trabajar con VS Code

Se puede compilar desde el propio editor con la extensión **LaTeX Workshop**. Solo hay que configurarla la primera vez:

1. Instala VS Code y la extensión LaTeX Workshop.
2. En la carpeta del cancionero, crea el fichero `.vscode/settings.json` con este contenido:

   ```json
   {
       "latex-workshop.latex.autoBuild.run": "never",
       "latex-workshop.latex.recipe.default": "xelatex (with index)",
       "latex-workshop.latex.recipes": [
           {
               "name": "xelatex (with index)",
               "tools": ["xelatexmk", "canciones", "aclamaciones", "xelatexmk"]
           },
           {
               "name": "xelatex",
               "tools": ["xelatexmk"]
           }
       ],
       "latex-workshop.latex.tools": [
           {
               "name": "xelatexmk",
               "command": "latexmk",
               "args": ["-xelatex", "-interaction=nonstopmode", "-synctex=1", "-outdir=./build/", "%DOC%"]
           },
           {
               "name": "canciones",
               "command": "texlua",
               "args": ["%DIR%/scripts/songidx.lua", "%DIR%/build/cancionesindexfile.sxd", "%DIR%/build/cancionesindexfile.sbx"]
           },
           {
               "name": "aclamaciones",
               "command": "texlua",
               "args": ["%DIR%/scripts/songidx.lua", "%DIR%/build/aclamacionesindexfile.sxd", "%DIR%/build/aclamacionesindexfile.sbx"]
           }
       ]
   }
   ```

   Es una configuración personal: git la ignora y no se sube al repositorio.
3. Abre la carpeta del cancionero en VS Code y, dentro, el fichero `source.tex`.
4. Pulsa `Ctrl+Alt+B` para compilar y `Ctrl+Alt+V` para ver el PDF.

Esto genera `build/source.pdf`, la versión con acordes y sin imágenes. Para las otras hay que usar `make`.

Si después de añadir canciones los números de página del índice no cuadran, compila otra vez.
