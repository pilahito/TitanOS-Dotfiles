#!/bin/bash
# ------------------------------------------------------------------
# cambiar-perfil.sh — Cambiador seguro de perfiles de dotfiles TitanOS
#
# Una sola cuenta, varios escritorios: cada perfil guarda SU conjunto
# completo de configuración de escritorio en ~/dotfiles-perfiles/NOMBRE/
# y solo uno está activo en ~/.config. Nunca se cambia en caliente:
# al terminar hay que cerrar sesión y volver a entrar.
#
# Uso:
#   cambiar-perfil.sh lista              perfiles (el activo con *)
#   cambiar-perfil.sh activo             nombre del perfil activo
#   cambiar-perfil.sh guardar            guarda el activo (sin cambiar)
#   cambiar-perfil.sh NOMBRE             cambia al perfil NOMBRE
#   cambiar-perfil.sh --simular NOMBRE   enseña qué haría, sin tocar nada
#
# Pasos al cambiar:
#   a) guarda los cambios del perfil activo en su carpeta
#   b) copia de seguridad con fecha en ~/dotfiles-perfiles/_copias/
#   c) restaura el perfil elegido (solo carpetas de escritorio; tus
#      documentos y ajustes personales no se tocan)
#   d) deja teclado "es" e idioma es_ES
#   e) avisa de que cierres sesión y vuelvas a entrar
#
# NUNCA se tocan (son tuyos y comunes a todos los perfiles):
#   fastfetch (tu logo TITANOS), fish, kitty, titan-os, documentos.
# ------------------------------------------------------------------
set -u
BASE="$HOME/dotfiles-perfiles"
ACTIVO_F="$BASE/.activo"
COPIAS="$BASE/_copias"

# Carpetas/archivos de ~/.config que pertenecen al ESCRITORIO del perfil.
ESCRITORIO=(hypr noctalia quickshell illogical-impulse gtk-3.0 gtk-4.0 qt5ct qt6ct
  Kvantum fuzzel rofi wofi waybar swaync dunst mako matugen wlogout ags caelestia
  DankMaterialShell hyprpanel nwg-dock-hyprland nwg-panel kdeglobals starship.toml
  xdg-desktop-portal swww wallust ml4w hyde ambxst scroll)

activo() { cat "$ACTIVO_F" 2>/dev/null || echo original; }

guardar() {
    local p="$1" d="$BASE/$1/config"
    mkdir -p "$d"
    for c in "${ESCRITORIO[@]}"; do
        if [ -e "$HOME/.config/$c" ]; then
            rm -rf "${d:?}/$c"; cp -a "$HOME/.config/$c" "$d/$c"
        else
            rm -rf "${d:?}/$c"
        fi
    done
    date '+%F %T' > "$BASE/$p/guardado"
}

forzar_espanol() {
    # Teclado español en cualquier config de Hyprland (Lua o .conf) y en scroll.
    grep -rl --include='*.lua' --include='*.conf' -E 'kb_layout' "$HOME/.config/hypr" 2>/dev/null | while read -r f; do
        sed -i -E 's/(kb_layout[[:space:]]*=[[:space:]]*)"?[a-z,]+"?/\1"es"/' "$f"
    done
    [ -f "$HOME/.config/scroll/config" ] && sed -i -E 's/xkb_layout [a-z,]+/xkb_layout es/' "$HOME/.config/scroll/config"
}

case "${1:-}" in
    lista)
        a=$(activo)
        for d in "$BASE"/*/; do
            n=$(basename "$d"); [ "$n" = "_copias" ] && continue
            [ "$n" = "$a" ] && m="*" || m=" "
            nombre=$(sed -n 's/^NOMBRE=//p' "$d/perfil.conf" 2>/dev/null)
            estado=$(sed -n 's/^ESTADO=//p' "$d/perfil.conf" 2>/dev/null)
            printf '%s %-13s %s [%s]\n' "$m" "$n" "${nombre:-$n}" "${estado:-Sin verificar}"
        done ;;
    activo) activo ;;
    guardar) guardar "$(activo)"; echo "Guardado: $(activo)" ;;
    --simular)
        echo "Activo: $(activo) -> destino: ${2:-?}"
        for c in "${ESCRITORIO[@]}"; do
            [ -e "$HOME/.config/$c" ] || [ -e "$BASE/${2:-x}/config/$c" ] || continue
            if [ -e "$BASE/${2:-x}/config/$c" ]; then echo "  restaurar  $c"; else echo "  retirar    $c (no es del perfil destino)"; fi
        done ;;
    ""|-h|--help) sed -n '2,27p' "$0" ;;
    *)
        dest="$1"
        [ -d "$BASE/$dest/config" ] || { echo "No existe el perfil: $dest"; exit 1; }
        # Seguro: sin configuración de Hyprland te quedarías sin escritorio al entrar.
        [ -d "$BASE/$dest/config/hypr" ] || { echo "El perfil $dest no tiene configuración de Hyprland (config/hypr): no se cambia."; exit 2; }
        a=$(activo)
        [ "$dest" = "$a" ] && { echo "Ya estás en $dest"; exit 0; }
        # a) guardar el activo
        guardar "$a"
        # b) copia con fecha
        mkdir -p "$COPIAS"
        tar czf "$COPIAS/$(date +%Y%m%d-%H%M%S)-$a.tar.gz" -C "$BASE/$a" config 2>/dev/null
        # c) restaurar el destino (retira restos del anterior que no son del destino)
        for c in "${ESCRITORIO[@]}"; do
            rm -rf "${HOME:?}/.config/$c"
            [ -e "$BASE/$dest/config/$c" ] && cp -a "$BASE/$dest/config/$c" "$HOME/.config/$c"
        done
        # c2) escritorio que usa este perfil (ESCRITORIO= en su perfil.conf).
        #     Sin ese dato: end4-pC solo si el perfil lo trae; si no, Noctalia
        #     (si no, el arranque buscaría un end4-pC que no existe y te quedarías sin barra).
        esc=$(sed -n 's/^ESCRITORIO=//p' "$BASE/$dest/perfil.conf" 2>/dev/null | head -1)
        if [ -z "$esc" ]; then
            if [ -d "$BASE/$dest/config/quickshell/end4-pC" ]; then esc=end4-pc; else esc=noctalia; fi
        fi
        # end4-pc solo es válido si el perfil lo trae; en otro caso, Noctalia
        if [ "$esc" = "end4-pc" ] && [ ! -d "$BASE/$dest/config/quickshell/end4-pC" ]; then esc=noctalia; fi
        [ "$esc" = "end4-pc" ] || [ "$esc" = "noctalia" ] || esc=noctalia
        mkdir -p "$HOME/.config/titan-os"
        echo "$esc" > "$HOME/.config/titan-os/escritorio"
        # d) español
        forzar_espanol
        echo "$dest" > "$ACTIVO_F"
        # recarga doble: la 1ª carga los complementos (hyprbars), la 2ª ya lee sus ajustes
        if [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then hyprctl reload >/dev/null 2>&1; sleep 2; hyprctl reload >/dev/null 2>&1; fi
        # e) aviso
        msg="Perfil «$dest» preparado. Cierra sesión y vuelve a entrar con tu misma cuenta para aplicarlo."
        grep -q '^SESION=scroll' "$BASE/$dest/perfil.conf" 2>/dev/null && \
            msg="$msg En la pantalla de inicio elige la sesión «scroll»."
        echo "$msg"
        notify-send -a TitanOS "Cambio de perfil" "$msg" 2>/dev/null ;;
esac
