#!/bin/bash

read -p "Ingresa el primer numero a multiplicar:  " numero1
read -p "El segundo: " numero2


if [[ -z "$numero1" || -z "$numero2" ]]; then
	echo "Error; necesitamos dos ambos numeros."
	exit 1
else
	echo "El resultado de multiplicar ${numero1} por ${numero2} es $((numero1*numero2))"
fi
