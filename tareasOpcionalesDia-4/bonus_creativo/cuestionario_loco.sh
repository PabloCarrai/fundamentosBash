#!/bin/bash

read -p "Como te llamas?  " nombre
read -p "Cual es tu edad?  " edad
read -p "Cual es tu color favorito?  " color
read -p "Cual es tu frase desmotivante favorita  " frase

CYAN="\e[36m"
AMARILLO="\e[33m"
BOLD="\e[1m"
ITALIC="\e[3m"
RESET="\e[0m"

fila() {
  printf "${CYAN}│${RESET} %-14s : ${BOLD}%-27.27s${RESET} ${CYAN}│${RESET}\n" "$1" "$2"
}

echo ""
echo -e "${CYAN}╭──────────────────────────────────────────────╮${RESET}"
printf  "${CYAN}│${RESET} ${AMARILLO}${BOLD}%-44s${RESET} ${CYAN}│${RESET}\n" "PERFIL DE USUARIO"
echo -e "${CYAN}├──────────────────────────────────────────────┤${RESET}"

fila "Nombre" "$nombre"
fila "Edad"   "$edad años"
fila "Color"  "$color"

echo -e "${CYAN}├──────────────────────────────────────────────┤${RESET}"

while IFS= read -r linea; do
  printf "${CYAN}│${RESET} ${ITALIC}%-44s${RESET} ${CYAN}│${RESET}\n" "$linea"
done < <(echo "\"$frase\"" | fold -s -w 42)

echo -e "${CYAN}╰──────────────────────────────────────────────╯${RESET}"
