#!/bin/bash

LOG_FILE="gestion_usuarios.log"

log() {
    local NIVEL="$1"
    local MENSAJE="$2"
    local FECHA
    FECHA=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$FECHA] [$NIVEL] $MENSAJE" >> "$LOG_FILE"
    echo "$MENSAJE"
}

crear_usuario() {
    if [[ $EUID -ne 0 ]]; then
        log "ERROR" "Intento de ejecución sin privilegios de root."
        return 1
    fi

    local USUARIO="$1"

    if [[ -z "$USUARIO" ]]; then
        read -p "Ingresa el nombre del nuevo usuario: " USUARIO
    fi

    if [[ -z "$USUARIO" ]]; then
        log "ERROR" "El nombre de usuario estaba vacío."
        return 1
    elif id "$USUARIO" &>/dev/null; then
        log "WARN" "El usuario '$USUARIO' ya existe. Operación cancelada."
        return 1
    fi

    local PASSWORD PASSWORD_CONFIRMAR
    read -s -p "Ingresa la contraseña para $USUARIO: " PASSWORD
    echo ""
    read -s -p "Confirma la contraseña: " PASSWORD_CONFIRMAR
    echo ""

    if [[ "$PASSWORD" != "$PASSWORD_CONFIRMAR" ]]; then
        log "ERROR" "Las contraseñas no coinciden para el usuario '$USUARIO'."
        return 1
    fi

    # Ejecutar comandos y capturar errores técnicos en el log (2>> "$LOG_FILE")
    if useradd -m -s /bin/bash "$USUARIO" 2>> "$LOG_FILE"; then
        echo "$USUARIO:$PASSWORD" | chpasswd 2>> "$LOG_FILE"
        unset PASSWORD PASSWORD_CONFIRMAR
        
        # Registramos también qué usuario real ejecutó sudo ($SUDO_USER)
        log "INFO" "Usuario '$USUARIO' creado exitosamente por '${SUDO_USER:-$USER}'."
    else
        unset PASSWORD PASSWORD_CONFIRMAR
        log "ERROR" "Fallo crítico del sistema al ejecutar useradd para '$USUARIO'."
        return 1
    fi
}
