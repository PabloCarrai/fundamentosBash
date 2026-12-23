#!/bin/bash

#	Comentario

#	Echo imprime en salida estandar un mensaje(string)
echo "Hola Mundo"

#	Variables
NOMBRE="Pablo"

#	Imprimir el valor de NOMBRE
echo "Hola $NOMBRE"

#	Condicionales
if [ "$NOMBRE" == "Pablo" ]; then
	echo "Sos vos"
else
	echo "Y vos quien sos?"
fi

#	Bucle
for i in {1..3}; do
	echo "iteraccion $i"
done
