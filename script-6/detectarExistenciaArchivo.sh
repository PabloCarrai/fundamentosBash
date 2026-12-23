#!/bin/bash

ARCHIVO="config.txt"

if [ -f "$ARCHIVO" ]; then
	echo "El archivo $ARCHIVO existe"
else
	echo "No encontramos el archivo $ARCHIVO"
fi
