# -*- coding: utf-8 -*-
# ---
# jupyter:
#   jupytext:
#     formats: R:percent
#     text_representation:
#       extension: .R
#       format_name: percent
#       format_version: '1.3'
#       jupytext_version: 1.19.1
#   kernelspec:
#     display_name: R
#     language: R
#     name: ir
# ---

# %%
# Ejercicio 1: Asignación de variables y operaciones básicas

# 1) Variables en snake_case
nombre_estacion <- "Páramo de Santurbán"
latitud <- 7.2514
longitud <- -72.9069
elevacion_metros <- 3350
esta_activa <- TRUE  # logical en R

# 2) Colección con [Lat, Lon] (vector numérico)
coordenadas <- c(latitud, longitud)

# 3) Lista nombrada como "diccionario"
metadatos_estacion <- list(
  nombre = nombre_estacion,
  coordenadas = coordenadas,
  elevacion_metros = elevacion_metros,
  esta_activa = esta_activa
)

# 4) Extraer la longitud (R usa índices base 1)
longitud_extraida <- metadatos_estacion$coordenadas[2]

# 5) Actualizar elevación (+12.5 m)
metadatos_estacion$elevacion_metros <- metadatos_estacion$elevacion_metros + 12.5

# 6) Mensaje con interpolación
mensaje <- sprintf(
  "La estación %s se encuentra operativa en la longitud %f a una altura actualizada de %f msnm.",
  metadatos_estacion$nombre,
  longitud_extraida,
  metadatos_estacion$elevacion_metros
)

print(mensaje)

# --------------------------------------------------------------------
# Ejercicio 2: Trabajando con strings

# 1) Texto crudo
registro_crudo <- "   sAnTuaRio de fAuna Y flora iGuaQue   "

# 2) Eliminar espacios al inicio y al final
registro_limpio <- trimws(registro_crudo)

# 3) Convertir a Title Case
registro_titulo <- tools::toTitleCase(tolower(registro_limpio))

# 4) Reemplazar " Y " por " y "
registro_final <- gsub(" Y ", " y ", registro_titulo, fixed = TRUE)

# 5) Reporte con caracteres de escape
reporte <- paste0(
  "Reporte de Limpieza Toponímica:\n",
  "\tRegistro Original: \"", registro_crudo, "\"\n",
  "\tRegistro Limpio: \"", registro_final, "\"\n",
  "Estado: Listo para cruce espacial."
)

cat("\n", reporte, "\n")


# %%
