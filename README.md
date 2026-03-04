# Dxhiio's Custom BSPWM Dotfiles

![BSPWM Setup](https://via.placeholder.com/800x400.png?text=BSPWM+Dotfiles+Setup)

Este repositorio contiene mi configuración personal completa (Dotfiles) para un entorno de escritorio basado en **BSPWM** sobre Linux (Bare Metal). Está optimizado para un flujo de trabajo ágil, con soporte nativo para múltiples monitores, atajos de teclado personalizados y una barra de estado dinámica.

## ✨ Características Principales

*   **Gestor de Ventanas**: BSPWM + SXHKD.
*   **Soporte Multi-Monitor (3 pantallas)**:
    *   **Monitor Principal (HDMI-0)**: Resolución 1920x1080 @ 119.98Hz (Workspaces I-III). Polybar completa (IP, VPN, Sistema, Fecha).
    *   **Monitor Superior (DP-1)**: Resolución 1920x1080 @ 60Hz (Workspaces IV-VI). Polybar compacta (solo Workspaces).
    *   **Monitor Lateral (DP-3)**: Resolución 1366x768 @ 59.79Hz (Workspaces VII-IX). Polybar compacta (solo Workspaces).
*   **Visibilidad Global**: La Polybar en cada monitor muestra todos los escritorios disponibles (I-IX) para facilitar la navegación y evitar confusiones espaciales.
*   **Teclado**: Configurado por defecto en `us` (US Layout) puro, eliminando las molestas "dead keys".
*   **Autologin**: Script de instalación preparado para integrarse con `lightdm` (opcionalmente) y bootear directo a entorno gráfico.

## 📦 Dependencias

El script de instalación (`install.sh`) gestionará automáticamente las dependencias del sistema utilizando `apt`. Las herramientas principales son:
`bspwm`, `sxhkd`, `polybar`, `picom`, `rofi`, `kitty`, `dunst`, `eww`, `feh`, `flameshot`, `zsh` (Powerlevel10k).

## 🚀 Instalación Automática

El script de instalación detecta dinámicamente las rutas absolutas sin importar desde dónde lo clones. 

```bash
# 1. Clona este repositorio en tu directorio home
git clone https://github.com/Dxhiio/Dxhiio-BSPWM.git ~/Dxhiio-BSPWM

# 2. Entra al directorio
cd ~/Dxhiio-BSPWM

# 3. Da permisos de ejecución al instalador
chmod +x install.sh

# 4. Ejecuta el script (te pedirá contraseña para instalar dependencias con sudo)
./install.sh
```

## ⌨️ Atajos de Teclado (Keybindings)

Esta configuración usa la tecla **Windows (Super/Mod4)** como principal.

| Acción | Atajo (Shortcut) |
| :--- | :--- |
| **Abrir Terminal (Kitty)** | `Super + Enter` |
| **Cerrar Ventana Actual** | `Super + W` |
| **Forzar Cierre (Kill)** | `Super + Shift + W` |
| **Selector de Aplicaciones (Rofi)**| `Super + D` |
| **Selector de Temas** | `Super + Espacio` |
| **Selector de Fondos** | `Super + Q` |
| **Cambiar Workspace** | `Super + ,` / `Super + .` |
| **Recargar BSPWM** | `Super + Shift + R` |
| **Salir de BSPWM** | `Super + Shift + Q` |

## ⚙️ Estructura del Repositorio

*   `.config/`: Contiene toda la configuración gráfica (`bspwm`, `sxhkd`, `polybar`, `kitty`, `rofi`, etc.).
*   `home/`: Contiene las configuraciones para la terminal (`.zshrc`, `.p10k.zsh`).
*   `wallpapers/`: Almacena el fondo de pantalla por defecto aplicado a los monitores.
*   `install.sh`: Script autónomo de instalación.

---
**Nota:** Si vas a cambiar de monitores (por ejemplo, instalar en una laptop), asegúrate de modificar las líneas de `xrandr` y `bspc monitor` al inicio de `~/.config/bspwm/bspwmrc` para adaptarse a tus salidas de vídeo (ej. `eDP-1`, `DP-1`, etc.).
