#!/bin/bash
source ./funciones.sh

#	Crear un nuevo usuario pasando el nombre como argumento
#	Validar si el usuario ya existe
#	Registrar la acción en un log (usuarios.log)
#	Usar una función llamada crear_usuario definida en un archivo funciones.sh


if [[ $EUID -ne 0 ]]; then
    echo "Error: Ejecuta este script usando sudo."
    exit 1
fi

crear_usuario "$1"
