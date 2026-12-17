-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("hypridle")
    -- Escritorio elegido en la app TitanOS (Noctalia por defecto). Ver ~/.local/bin/titan-escritorio
    hl.exec_cmd("/home/USUARIO/.local/bin/titan-escritorio arranque")
    -- Hace que el botón «minimizar» propio de las apps X11 (p. ej. XClicker ES) mande la ventana al dock. Ver ~/.local/bin/titan-minimizar-x11
    hl.exec_cmd("/home/USUARIO/.local/bin/titan-minimizar-x11")
    -- Historial del portapapeles (texto e imágenes) para end4-pC y Prometeo; se guarda solo en este PC.
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    -- Iconos de Escritorio y tema por arranque, sin cambiar Noctalia.
    hl.exec_cmd("/mnt/velocidad/Apps/TITAN-Escritorio/inicio-titan")
    hl.exec_cmd("/home/USUARIO/.local/bin/titan-xwayland-es")
    hl.exec_cmd("xhost +SI:localuser:root")
end)
