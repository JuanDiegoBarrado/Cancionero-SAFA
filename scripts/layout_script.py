"""
Maquetado del cancionero: inserta las imágenes en el PDF compilado.

Lee el PDF compilado (versión con acordes) en build/, coloca cada imagen según
layout/locations.json y guarda el resultado en la raíz del proyecto.
Se ejecuta con "make layout" o directamente con "python scripts/layout_script.py".

Formato de locations.json: lista de entradas [página, [x, y, ancho, alto], imagen]
  - página: número de página del PDF (empezando en 1)
  - x, y:   esquina superior izquierda de la imagen, en puntos (1 pt = 1/72")
            medidos desde la esquina superior izquierda de la página
  - ancho, alto: tamaño de la imagen en puntos (A4 = 595 x 842 pt)
  - imagen: ruta de la imagen relativa a la carpeta layout/
"""
import json
from pathlib import Path

import fitz  # PyMuPDF

ROOT_DIR = Path(__file__).resolve().parent.parent
LAYOUT_DIR = ROOT_DIR / "layout"

INPUT_PDF = ROOT_DIR / "build" / "source.pdf"
LOCATIONS_FILE = LAYOUT_DIR / "locations.json"
OUTPUT_PDF = ROOT_DIR / "cancionero.pdf"

with open(LOCATIONS_FILE, encoding="utf-8") as f:
    locations = json.load(f)

doc = fitz.open(str(INPUT_PDF))

for page_number, (x, y, width, height), image in locations:
    rect = fitz.Rect(x, y, x + width, y + height)
    doc[page_number - 1].insert_image(rect, filename=str(LAYOUT_DIR / image), keep_proportion=False)

doc.save(str(OUTPUT_PDF), deflate=True)  # conserva enlaces y marcadores
doc.close()

print(f"{len(locations)} imágenes insertadas en {OUTPUT_PDF}")
