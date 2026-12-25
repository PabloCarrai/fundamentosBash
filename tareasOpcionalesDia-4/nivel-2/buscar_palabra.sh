#!/bin/bash


#!/bin/bash

archivo="$1"
palabra="$2"

verificar_elemento(){
	if [ -z "$archivo" ] || [ -z "$palabra" ]; then
	  echo "Falta el primer o el segundo argumento"
	  exit 1
	fi
}

buscar_palabra(){
	if grep -qw "$palabra" "$archivo"; then
	  echo "La palabra ${palabra} existe dentro del archivo ${archivo} Existe"
	else
	  echo "No existe"
	fi
}

if verificar_elemento  "$archivo" "$palabra"; then
  buscar_palabra 
else  
  echo "Algo Falló..."
fi
