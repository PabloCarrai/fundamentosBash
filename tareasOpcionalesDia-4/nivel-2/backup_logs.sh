#!/bin/bash

ruta="/home/ed/backups/"

eliminar_logs_viejos(){
	find "$ruta" -type f -name "*.tar.gz" -mtime +7 -delete
	echo "Archivos eliminados...."
}

comprimir_logs(){
	local objetivo="/var/log/"
	local archivo="${ruta}respaldo_$(date +%F_%H-%M-%S).tar.gz"
	
	tar -czvf "$archivo" "$objetivo"
	chown ed:ed "$archivo"  # Para que el archivo no quede solo como root
	echo "Archivo logs comprimidos"
}

chequear_destino(){
	if [ -d "$ruta" ]; then
	  echo "La carpeta existe..."
	else
	  echo "La carpeta no existe, creándola..."
	  mkdir -p "$ruta"
	  chown -R ed:ed "$ruta"
	  chmod 755 "$ruta"
	fi
}

if [ "$(id -u)" -eq 0 ]; then
  echo "OK"
  chequear_destino
  comprimir_logs
  eliminar_logs_viejos
else
  echo "Error: ejecutá este script con sudo (ej: sudo $0)" >&2
  exit 1
fi

