#!/bin/bash
# Script para iniciar aplicaciones en el monitor secundario

# --- Configuración Inicial ---
# Reemplaza 'HDMI-A-2' con el nombre de tu monitor secundario si es diferente.
MONITOR_SECUNDARIO="HDMI-A-2"
WORKSPACE_ID="10"

# --- Aplicaciones a ejecutar ---
# Define la terminal y el comando para cada aplicación
# Nota: Se usa 'kitty' por su estabilidad, si prefieres 'alacritty', puedes cambiarlo.
declare -A apps=(
    ["cmatrix"]="kitty --class cmatrix_app -e cmatrix -s"
    ["btop"]="kitty --class btop_app -e btop"
    ["cava"]="kitty --class cava_app -e cava"
    ["pipes"]="kitty --class pipes_app -e /home/d1ll/omarchy/pipes.sh-1.3.0/pipes.sh"
)

# --- Lógica del Script ---
# 1. Asegurar que el workspace 10 existe y está en el monitor secundario
hyprctl dispatch workspace "$WORKSPACE_ID"
hyprctl dispatch moveworkspacetomonitor "$WORKSPACE_ID" "$MONITOR_SECUNDARIO"

# 2. Esperar un momento para que Hyprland procese los comandos
sleep 1

# 3. Definir reglas de ventana (windowrulev2) para posicionar y silenciar
# Estas reglas se aplicarán de forma persistente en tu configuración.
# Las añadiremos en el paso 3.

# 4. Iniciar las aplicaciones
for app in "${!apps[@]}"; do
    hyprctl dispatch exec "[workspace $WORKSPACE_ID silent] ${apps[$app]}"
    sleep 0.3   # Pequeña pausa para evitar sobrecargar el sistema
done

echo "Inicio de aplicaciones en el monitor secundario completado."
