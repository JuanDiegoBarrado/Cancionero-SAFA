---
title: Imágenes
nav_order: 6
---

# Imágenes

Las portadas y las imágenes que rellenan huecos no están en el documento de LaTeX. Se colocan al final, encima del PDF ya compilado, siguiendo la lista de `layout/locations.json`.

Solo las lleva la versión con acordes, `cancionero.pdf`. La versión sin acordes sale sin imágenes.

## El fichero locations.json

Cada línea es una imagen:

```text
[45, [321, 600, 231, 185], "images/Huecos/17.jpg"],
```

| Valor | Qué es |
|---|---|
| `45` | Página del PDF, contando desde la primera |
| `321, 600` | Posición de la esquina superior izquierda de la imagen: distancia desde la izquierda y desde arriba |
| `231, 185` | Ancho y alto |
| `"images/Huecos/17.jpg"` | La imagen, dentro de la carpeta `layout/` |

Tres cosas a tener en cuenta:

- **La página es la del PDF, no la impresa.** Las primeras hojas no llevan la misma numeración, así que la página 45 del PDF lleva impreso un 41. Vale el número que muestra el visor de PDF en su barra.
- **Las medidas van en puntos.** Un A4 mide 595 × 842 puntos, y 1 cm son 28,35 puntos.
- **La imagen se estira hasta llenar el ancho y el alto indicados.** Para que no se deforme, el alto tiene que ser *ancho × alto original ÷ ancho original*. Una foto de 1600 × 1200 píxeles con 200 puntos de ancho necesita 150 de alto.

Todas las líneas terminan en coma menos la última.

## Colocar una imagen

**1.** Guarda la imagen en `layout/images/Huecos/`.

**2.** Genera la versión con acordes (`make chords`), abre `build/source.pdf` y busca el hueco. Apunta la página del PDF y la posición. Algunos visores muestran las coordenadas del ratón: en SumatraPDF, con la tecla `m`.

**3.** Añade la línea en `layout/locations.json`, en orden de página para encontrarla luego con facilidad.

**4.** Ejecuta `make layout` y mira el resultado en `cancionero.pdf`. Si solo has cambiado `locations.json`, no se vuelve a compilar el cancionero, así que se puede ir ajustando rápido.

Como referencia, con el estilo actual la columna izquierda empieza a 28 puntos del borde, la derecha a 320, y cada una mide unos 265 de ancho.

## Portadas

Funcionan igual. Cada listado empieza con una página que solo lleva su nombre ("Parte II, Misa"), y la imagen de la portada, que tiene el fondo blanco, se coloca encima y lo tapa. Las que se usan ahora están en `layout/images/WeTransfer/`.

Para cambiar una portada, guarda la imagen nueva y cambia el nombre en su línea de `locations.json`. Si no tiene las mismas proporciones, ajusta también el ancho y el alto.

Si en lugar de eso sustituyes el fichero y mantienes el nombre, `make` no se entera de que ha cambiado. Coloca las imágenes directamente con `python scripts/layout_script.py`.

## Después de cambiar canciones

Las imágenes van a una página fija. Al añadir, quitar o alargar una canción se mueven las que van detrás, cambian los huecos y las imágenes ya no caen donde deben: pueden quedar encima de la letra. No hay forma de evitarlo, porque los huecos son los que sobran entre canciones.

Por eso conviene **dejar las imágenes para el final**, cuando las canciones ya estén cerradas:

1. Genera el cancionero completo con `make layout`.
2. Recorre `cancionero.pdf` desde la primera página que haya cambiado. Lo anterior sigue en su sitio.
3. Las portadas suelen ser lo más fácil: casi siempre basta con corregir el número de página. Como cada listado empieza en página impar, se mueven de dos en dos.
4. Para las de relleno, busca los huecos nuevos y cambia la página, la posición y el tamaño. Si alguna ya no cabe en ningún sitio, quita su línea.

Si el cambio es pequeño y la canción sigue ocupando lo mismo, por ejemplo al corregir una errata o un acorde, no suele moverse nada.
