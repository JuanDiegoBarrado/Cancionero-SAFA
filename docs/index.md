---
title: Inicio
nav_order: 1
---

# Cancionero Pastoral SAFA

Esta es la documentación para mantener el cancionero: cómo generarlo, cómo añadir canciones y cómo cambiar su aspecto. No hace falta ser experto en LaTeX. Para corregir o añadir canciones basta con copiar el formato de una que ya exista; para cambiar el estilo viene bien saber lo básico.

![Portada, índice, una página de canciones y la portada de un listado](img/paginas.png)

## ¿Qué quieres hacer?

| Quiero... | Página |
|---|---|
| Generar el PDF por primera vez | [Instalación](instalacion.md) |
| Añadir, quitar o corregir una canción | [Canciones](canciones.md) |
| Saber cómo se escriben los acordes | [Canciones](canciones.md#acordes) |
| Crear un listado nuevo o cambiar el orden | [Listados](listados.md) |
| Cambiar colores, letra o espacios | [Estilo](estilo.md) |
| Cambiar una portada o mover una imagen | [Imágenes](maquetado.md) |
| Entender un error | [Problemas frecuentes](problemas.md) |
| Saber cómo está montado | [Cómo funciona por dentro](funcionamiento.md) |

## La idea en tres líneas

1. Cada canción es un fichero de `content/songs/`.
2. Cada listado (General, Misa, Pascua...) es un fichero de `content/songlists/` que dice qué canciones lleva y en qué orden.
3. El aspecto está aparte, en `content/styles/`, así que se puede cambiar sin tocar las canciones.
