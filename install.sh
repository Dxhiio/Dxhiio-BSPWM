#!/usr/bin/env bash

# ==============================================================================
# Installer for Dxhiio's BSPWM Dotfiles
# ==============================================================================

# Variables de entorno y rutas relativas
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"
WALLPAPER_DIR="$HOME/Imágenes/wallpapers/Themes/Default"

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

echo -e "${GREEN}[*] Bienvenido al instalador de Dotfiles de Dxhiio [*]${NC}"

# ==============================================================================
# 1. Verificar e instalar dependencias
# ==============================================================================
echo -e "
${YELLOW}[!] Verificando e instalando dependencias de sistema...${NC}"

# Paquetes base y utilidades
DEPENDENCIES=(
    "bspwm" "sxhkd" "polybar" "rofi" "kitty" "dunst" "feh" 
    "flameshot" "xclip" "jq" "curl" "wget" "git" "zsh" 
    "fonts-noto-color-emoji" "papirus-icon-theme" "x11-xserver-utils"
    "translate-shell" "wmname" "picom"
)

sudo apt update
for pkg in "${DEPENDENCIES[@]}"; do
    if dpkg -l | grep -qw "$pkg"; then
        echo -e "${GREEN}[✔] $pkg ya está instalado.${NC}"
    else
        echo -e "${YELLOW}[!] Instalando $pkg...${NC}"
        sudo apt install -y "$pkg"
    fi
done

# ==============================================================================
# 2. Configurar estructura de directorios
# ==============================================================================
echo -e "
${YELLOW}[!] Configurando directorios locales...${NC}"

mkdir -p "$CONFIG_DIR"
mkdir -p "$WALLPAPER_DIR"

# ==============================================================================
# 3. Copiar archivos de configuración
# ==============================================================================
echo -e "
${YELLOW}[!] Instalando dotfiles en $CONFIG_DIR...${NC}"

# Copiar configuraciones de .config
cp -r "$DOTFILES_DIR/.config/bspwm" "$CONFIG_DIR/"
cp -r "$DOTFILES_DIR/.config/sxhkd" "$CONFIG_DIR/"
cp -r "$DOTFILES_DIR/.config/polybar" "$CONFIG_DIR/"
cp -r "$DOTFILES_DIR/.config/rofi" "$CONFIG_DIR/" 2>/dev/null || true
cp -r "$DOTFILES_DIR/.config/kitty" "$CONFIG_DIR/" 2>/dev/null || true
cp -r "$DOTFILES_DIR/.config/picom" "$CONFIG_DIR/" 2>/dev/null || true
cp -r "$DOTFILES_DIR/.config/eww" "$CONFIG_DIR/" 2>/dev/null || true
cp -r "$DOTFILES_DIR/.config/dunst" "$CONFIG_DIR/" 2>/dev/null || true
cp -r "$DOTFILES_DIR/.config/jgmenu" "$CONFIG_DIR/" 2>/dev/null || true

# Copiar archivos root del home (.zshrc, .p10k.zsh)
echo -e "${YELLOW}[!] Copiando configuraciones del home...${NC}"
cp -a "$DOTFILES_DIR/home/." "$HOME/"

# Configurar Wallpaper
echo -e "${YELLOW}[!] Copiando Wallpaper...${NC}"
cp -r "$DOTFILES_DIR/wallpapers/Default/"* "$WALLPAPER_DIR/" 2>/dev/null || true

# ==============================================================================
# 4. Asignar permisos de ejecución
# ==============================================================================
echo -e "
${YELLOW}[!] Otorgando permisos de ejecución a los scripts...${NC}"
chmod +x "$CONFIG_DIR/bspwm/bspwmrc"
chmod +x "$CONFIG_DIR/bspwm/scripts/"* 2>/dev/null || true
chmod +x "$CONFIG_DIR/polybar/launch.sh"
chmod +x "$CONFIG_DIR/polybar/scripts/"* 2>/dev/null || true

# ==============================================================================
# 5. Configurar sesión de usuario
# ==============================================================================
echo -e "
${YELLOW}[!] Asegurando que bspwm sea el default session y teclado US...${NC}"
if [ -f "$HOME/.zshrc" ]; then
    sed -i 's/setxkbmap.*/setxkbmap us/' "$HOME/.zshrc"
fi

echo -e "
${GREEN}[✔] ¡Instalación Completada Exitosamente!${NC}"
echo -e "${GREEN}[✔] Reinicia tu sesión o presiona Super + Shift + R para recargar bspwm.${NC}"
