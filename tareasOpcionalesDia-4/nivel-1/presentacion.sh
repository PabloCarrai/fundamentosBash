#!/bin/bash

#	Pedimos nombre
read -p "Ingresa tu nombre: " nombre 
read -p "Tu edad: " edad

if [[ -z "$nombre" || -z "$edad" ]]; then
	echo "Necesitamos ambos datos"
	exit 1
else 
	echo "Hola ${nombre}, tenés ${edad} años. Bienvenido al mundo de Bash"
fi
