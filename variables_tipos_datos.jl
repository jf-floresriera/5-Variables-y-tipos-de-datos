# -*- coding: utf-8 -*-
# ---
# jupyter:
#   jupytext:
#     formats: jl:percent
#     text_representation:
#       extension: .jl
#       format_name: percent
#       format_version: '1.3'
#       jupytext_version: 1.19.1
#   kernelspec:
#     display_name: Julia 1.10
#     language: julia
#     name: julia-1.10
# ---

# %%
# Ejercicio 1: Asignación de variables y operaciones básicas

# 1) Variables en snake_case
nombre_estacion = "Páramo de Santurbán"
latitud = 7.2514
longitud = -72.9069
elevacion_metros = 3350
esta_activa = true  # Bool en Julia

# 2) Colección con [Lat, Lon] (Vector{Float64})
coordenadas = [latitud, longitud]

# 3) Diccionario de metadatos
metadatos_estacion = Dict(
    "nombre" => nombre_estacion,
    "coordenadas" => coordenadas,
    "elevacion_metros" => elevacion_metros,
    "esta_activa" => esta_activa
)

# 4) Extraer la longitud (Julia usa índices base 1)
coordenadas_dic = metadatos_estacion["coordenadas"]
longitud_extraida = coordenadas_dic[2]

# 5) Actualizar elevación (+12.5 m)
metadatos_estacion["elevacion_metros"] += 12.5

# 6) Mensaje con interpolación
mensaje = "La estación $(metadatos_estacion["nombre"]) se encuentra operativa " *
          "en la longitud $(longitud_extraida) " *
          "a una altura actualizada de $(metadatos_estacion["elevacion_metros"]) msnm."

println(mensaje)

# --------------------------------------------------------------------
# Ejercicio 2: Trabajando con strings

# 1) Texto crudo
registro_crudo = "   sAnTuaRio de fAuna Y flora iGuaQue   "

# 2) Eliminar espacios al inicio y al final
registro_limpio = strip(registro_crudo)

# 3) Convertir a Title Case (pasando por minúsculas)
registro_titulo = titlecase(lowercase(registro_limpio))

# 4) Reemplazar " Y " por " y "
registro_final = replace(registro_titulo, " Y " => " y ")

# 5) Reporte con caracteres de escape
reporte = "Reporte de Limpieza Toponímica:\n" *
          "\tRegistro Original: \"$registro_crudo\"\n" *
          "\tRegistro Limpio: \"$registro_final\"\n" *
          "Estado: Listo para cruce espacial."

println()
println(reporte)

