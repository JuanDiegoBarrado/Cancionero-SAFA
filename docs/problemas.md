---
title: Problemas frecuentes
nav_order: 7
---

# Problemas frecuentes

## Dónde mirar el error

Cuando algo falla, `make` se para y muestra muchas líneas. La importante es la primera que empieza por `!`. Se puede buscar también en `build/source.log` (o `build/lyrics/source.log` en la versión sin acordes):

```bash
grep -A 5 "^!" build/source.log
```

Debajo suele aparecer `l.` seguido del número de la línea en la que se ha parado.

## Errores al compilar

| Mensaje | Qué pasa | Solución |
|---|---|---|
| `File './content/songs/...' not found` | Un listado incluye un fichero que no existe | Revisa el nombre en el listado: prefijo, tildes y guiones bajos |
| `Encountered \beginsong without seeing an \endsong` | A la canción anterior le falta `\endsong` | Añádelo al final de esa canción |
| `Encountered \beginchorus without seeing an \endverse` | Falta cerrar el bloque anterior | Cierra cada `\begin...` con su `\end...` |
| `Undefined control sequence` | Un comando mal escrito | Mira la línea que indica: el comando erróneo es lo último que aparece |
| `The font "..." cannot be found` | La letra no está instalada en el ordenador | Instálala o elige otra en `\songfont` |
| `Undefined color '...'` | Ese color no existe | Usa un nombre de la lista *dvipsnames*, respetando las mayúsculas |

## Problemas con make

**`make: command not found`.** En Windows el comando se llama `gmake` (el de Strawberry Perl) o `mingw32-make` (el de MSYS2). Si acabas de instalarlo, abre una terminal nueva.

**Falla con `mkdir`, `printf` o `rm`.** Estás en PowerShell o en el símbolo del sistema. Usa Git Bash.

**`No module named 'fitz'`.** Falta PyMuPDF: `python -m pip install pymupdf`.

**No puede escribir el PDF (`Permission denied`).** Lo tienes abierto en un programa que lo bloquea. Ciérralo y repite.

**Se queda parado sin decir nada.** Puede que MiKTeX esté pidiendo permiso para instalar un paquete en una ventana que ha quedado detrás.

**Todo parece bien, pero el resultado no cuadra.** Empieza de cero con `make clean` y después `make`.

## El resultado no es el esperado

**Una canción no sale.** Comprueba que algún fichero de `content/songlists/` la incluye y que la línea no empieza por `%`.

**La numeración empieza en 0, se repite o vuelve a empezar.** Falta o sobra una línea en `content/mainmatter.tex`. Mira [La numeración](listados.md#la-numeración).

**Los números de página del índice no coinciden.** Pasa al compilar desde VS Code después de añadir canciones. Compila otra vez, o usa `make`, que ya repite los pasos necesarios.

**Dos palabras salen juntas en la versión sin acordes.** El espacio está detrás del acorde en lugar de delante. Mira [Acordes](canciones.md#acordes).

**En la versión sin acordes aparece "Intro" suelto o un hueco al principio de una canción.** Pon esa estrofa entre `\ifchorded` y `\fi`, como se explica en [Cejilla, intros y partes instrumentales](canciones.md#cejilla-intros-y-partes-instrumentales).

**`\transpose` no cambia los acordes.** Solo funciona en canciones escritas en cifrado americano. Mira [Cambiar de tono](canciones.md#cambiar-de-tono).

**Una imagen tapa la letra.** Las canciones se han movido. Mira [Después de cambiar canciones](maquetado.md#después-de-cambiar-canciones).
