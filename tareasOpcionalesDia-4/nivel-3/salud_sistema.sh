#!/bin/bash

echo -e "Hora\t\t\tMemoria\t\tDisco (root)\tCPU"
segundos="3600"
fin=$((SECONDS+segundos))
contador=0
log="alertas_cpu.log"

while [ $SECONDS -lt $fin ]; do
    TIEMPO=$(date "+%Y-%m-%d %H:%M:%S")
    MEMORIA=$(free -m | awk 'NR==2{printf "%.f%%\t\t", $3*100/$2 }')
    DISCO=$(df -h | awk '$NF=="/"{printf "%s\t\t", $5}')
    CPU=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{printf("%.f", 100 - $1)}')

    echo -e "$TIEMPO\t$MEMORIA$DISCO$CPU%"

    if [ "$CPU" -ge 80 ]; then
        contador=$((contador + 1))
        echo "🚨 ALERTA CRÍTICA: CPU superó el 80% durante 3 mediciones seguidas ($CPU%)" >> $log
        if [ "$contador" -ge 3 ]; then
	   break
	fi
    else
        contador=0
    fi
    sleep 3
done
