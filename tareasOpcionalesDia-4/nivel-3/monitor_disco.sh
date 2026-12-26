#!/bin/bash
ADMIN="https://ntfy.sh/revisiondeservicios"
USO_RAIZ=$(df / | grep / | awk '{print $5}' | sed 's/%//g')
TAMANO_HOME=$(du -sh /home | awk '{print $1}' | sed 's/G//g')
LOG="monitor-disco$(date +%Y%m%d).log"


if [ "$USO_RAIZ" -ge 90 ]; then
    echo "¡Alerta: Partición / al ${USO_RAIZ}%!" | curl -d  "Alerta Partición /" $ADMIN > /dev/null 2>&1
	echo "¡Alerta: Partición / al ${USO_RAIZ}%!" >> "$LOG"
fi

if (( $(echo "$TAMANO_HOME > 2" | bc -l) )); then
    echo "¡Alerta: /home ocupa ${TAMANO_HOME}GB!" | curl -d  "Alerta Directorio /home" $ADMIN > /dev/null 2>&1
    echo "¡Alerta: /home ocupa ${TAMANO_HOME}GB!" >> "$LOG"
fi
