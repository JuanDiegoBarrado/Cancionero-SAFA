# =============================================================================
#  Makefile del cancionero
# -----------------------------------------------------------------------------
#  make / make all  -> compila las dos versiones y maqueta la de acordes
#  make chords      -> compila la versión con acordes  -> build/source.pdf
#  make lyrics      -> compila la versión sin acordes  -> cancionero_sin_acordes.pdf
#  make layout      -> inserta las imágenes en la versión con acordes
#                      (la compila antes si hace falta) -> cancionero.pdf
#  make clean       -> borra los ficheros generados
#
#  Solo se recompila lo que haya cambiado desde la última vez (canciones,
#  listas, estilos, macros...). Para forzar una compilación completa:
#  make clean && make
#
#  Requisitos: XeLaTeX, latexmk y texlua (incluidos en TeX Live y MiKTeX),
#  y Python 3 con PyMuPDF (pip install pymupdf) para el maquetado.
#  En Windows se puede usar desde Git Bash o MSYS2 (comando make o mingw32-make).
# =============================================================================

MAIN         := source
BUILD        := build
LYRICS_BUILD := $(BUILD)/lyrics

CHORDS_PDF   := $(BUILD)/$(MAIN).pdf
LYRICS_PDF   := cancionero_sin_acordes.pdf
LAYOUT_PDF   := cancionero.pdf

# Ficheros de los que depende el documento: si cambia alguno, se recompila.
SOURCES := $(MAIN).tex cancionero.sty $(wildcard content/*.tex content/*/*.tex)

# Índices de canciones (los creados con \newindex en source.tex).
INDEXES := cancionesindexfile aclamacionesindexfile

# -synctex=1 permite saltar entre el PDF y el código fuente desde el editor.
LATEXMK := latexmk -xelatex -interaction=nonstopmode -synctex=1
SONGIDX := texlua scripts/songidx.lua

ifeq ($(OS),Windows_NT)
  PYTHON ?= python
else
  PYTHON ?= python3
endif

# Genera los índices (.sbx) de la carpeta $(1) a partir de los datos que deja
# la compilación (.sxd), con el script songidx.
define indexes
	$(foreach idx,$(INDEXES),$(SONGIDX) $(1)/$(idx).sxd $(1)/$(idx).sbx &&) true
endef

# Compila el fichero $(2) en la carpeta $(1). El resultado se llama siempre
# $(MAIN).pdf (-jobname). Los índices necesitan dos rondas: en una carpeta
# limpia, la primera compilación aún no tiene índice, así que las canciones
# caen unas páginas antes de donde acabarán y el primer índice sale con los
# números de página desplazados. La segunda ronda ya parte de un índice del
# tamaño correcto. -g fuerza a latexmk a recompilar aunque crea que no hace falta.
define compile
	$(LATEXMK) -jobname=$(MAIN) -outdir=$(1) $(2)
	$(call indexes,$(1))
	$(LATEXMK) -g -jobname=$(MAIN) -outdir=$(1) $(2)
	$(call indexes,$(1))
	$(LATEXMK) -g -jobname=$(MAIN) -outdir=$(1) $(2)
endef

.PHONY: all chords lyrics layout clean

all: lyrics layout

chords: $(CHORDS_PDF)

lyrics: $(LYRICS_PDF)

layout: $(LAYOUT_PDF)

$(CHORDS_PDF): $(SOURCES)
	$(call compile,$(BUILD),$(MAIN).tex)

# La versión sin acordes compila un fichero auxiliar que define \lyricsonly
# y carga $(MAIN).tex (ver source.tex). Se genera aquí en lugar de pasar el
# \def por línea de comandos porque latexmk en Windows estropea las barras.
$(LYRICS_PDF): $(SOURCES)
	mkdir -p $(LYRICS_BUILD)
	printf '%s\n' '\def\lyricsonly{}\input{$(MAIN).tex}' > $(LYRICS_BUILD)/lyrics.tex
	$(call compile,$(LYRICS_BUILD),$(LYRICS_BUILD)/lyrics.tex)
	cp $(LYRICS_BUILD)/$(MAIN).pdf $@

$(LAYOUT_PDF): $(CHORDS_PDF) layout/locations.json scripts/layout_script.py
	$(PYTHON) scripts/layout_script.py

clean:
	rm -rf $(BUILD) $(LAYOUT_PDF) $(LYRICS_PDF)
