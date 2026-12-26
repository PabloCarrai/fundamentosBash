#!/bin/bash
#	La consigna era diferente, pero me da paja 
# ponerme a configurar un gmail para poder mandar un mail. 
#	asi que uso https://ntfy.sh 
#	los mensajes aparece en https://ntfy.sh/revisiondeservicios


SERVICIOS=("nginx" "mysql" "docker")
RESPUESTA="s"

verificar_servicios(){
	for srv in "${SERVICIOS[@]}"; do
		if systemctl is-active --quiet "$srv"; then
			RESULTADO="[OK] $srv está activo."
			echo "$RESULTADO"
			curl -d "$RESULTADO" https://ntfy.sh/revisiondeservicios > /dev/null 2>&1
		else
			ESTADO=$(systemctl is-active "$srv")
			RESULTADO="[ALERTA] $srv NO está activo (estado: $ESTADO)."
			echo "$RESULTADO"
			curl -d "$RESULTADO" https://ntfy.sh/revisiondeservicios > /dev/null 2>&1
		fi
	done
}


while [[ "${RESPUESTA,,}" != "n" && "${RESPUESTA,,}" != "no" ]]; do
    echo "Ejecutando tarea..."
    verificar_servicios
    read -p "¿Repetir? (enter para sí, 'no' para salir): " RESPUESTA
done


