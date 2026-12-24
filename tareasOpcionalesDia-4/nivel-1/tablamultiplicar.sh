#!/bin/bash

echo "Bienvenido a la tabla del $1"
if [[ -z "$1" ]]; then
  echo "Error: Tenés que pasar un número como argumento."
  exit 1
else 
	for n in {1..10}; do
		echo "$1 X $n = $(($1*n))"
	done  
fi


