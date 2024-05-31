#!/bin/bash

# Crear un nuevo archivo SQL para consolidar el contenido
consolidado="consolidado.sql"

# Asegurarse de que el archivo consolidado esté vacío
> "$consolidado"

# Lista de directorios
directorios=("general" "storage" "manufacturing" "transactions")

# Lista de tipos de archivos
tipos=("structure.sql" "procedures.sql" "content.sql")

# Bucle para recorrer cada directorio y tipo de archivo
for dir in "${directorios[@]}"; do
	for tipo in "${tipos[@]}"; do
		archivo="./$dir/$tipo"
		# Verificar si el archivo existe antes de intentar incluirlo
		if [[ -f "$archivo" ]]; then
			echo "-- Contenido de $archivo" >> "$consolidado"
			cat "$archivo" >> "$consolidado"
		fi
	done
done

# Opcional: Incluir el archivo de prueba si existe
archivo_prueba="./test.sql"
if [[ -f "$archivo_prueba" ]]; then
	echo "-- Contenido de $archivo_prueba (opcional)" >> "$consolidado"
	cat "$archivo_prueba" >> "$consolidado"
fi

# El archivo consolidado.sql ahora contiene todo el contenido de los archivos incluidos
echo "El contenido se ha consolidado en $consolidado"
