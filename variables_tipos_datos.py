# Ejercicio 1: Asignación de variables y operaciones básicas

# 1) Variables en snake_case
nombre_estacion = "Páramo de Santurbán"
latitud = 7.2514
longitud = -72.9069
elevacion_metros = 3350
esta_activa = True  # bool en Python

# 2) Colección con [Lat, Lon]
coordenadas = [latitud, longitud]

# 3) Diccionario de metadatos
metadatos_estacion = {
    "nombre": nombre_estacion,
    "coordenadas": coordenadas,
    "elevacion_metros": elevacion_metros,
    "esta_activa": esta_activa,
}

# 4) Extraer la longitud (Python usa índices base 0)
longitud_extraida = metadatos_estacion["coordenadas"][1]

# 5) Actualizar elevación (+12.5 m)
metadatos_estacion["elevacion_metros"] += 12.5

# 6) Mensaje con interpolación (f-string)
mensaje = (
    f"La estación {metadatos_estacion['nombre']} se encuentra operativa "
    f"en la longitud {longitud_extraida} "
    f"a una altura actualizada de {metadatos_estacion['elevacion_metros']} msnm."
)

print(mensaje)

# --------------------------------------------------------------------
# Ejercicio 2: Trabajando con strings

# 1) Texto crudo
registro_crudo = "   sAnTuaRio de fAuna Y flora iGuaQue   "

# 2) Eliminar espacios al inicio y al final
registro_limpio = registro_crudo.strip()

# 3) Convertir a Title Case
registro_titulo = registro_limpio.title()

# 4) Reemplazar " Y " por " y "
registro_final = registro_titulo.replace(" Y ", " y ")

# 5) Reporte con caracteres de escape
reporte = (
    "Reporte de Limpieza Toponímica:\n"
    f"\tRegistro Original: \"{registro_crudo}\"\n"
    f"\tRegistro Limpio: \"{registro_final}\"\n"
    "Estado: Listo para cruce espacial."
)

print()
print(reporte)
