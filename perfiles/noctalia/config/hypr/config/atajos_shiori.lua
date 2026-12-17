-- Lista de atajos de TITAN para la página "Atajos" de los ajustes de shiori.
-- Solo informa (filas fijas); los atajos reales siguen en binds.lua.
local filas = {
  -- Shell
  { "SUPER + Space", "Quickshell: Lanzador de aplicaciones" },
  { "SUPER + period", "Quickshell: Lanzador (escribe : para emojis)" },
  { "SUPER + X", "Quickshell: Multimedia y volumen" },
  { "SUPER + A", "Quickshell: Notificaciones" },
  { "SUPER + Z", "Quickshell: Ajustes" },
  { "SUPER + L", "Quickshell: Bloquear pantalla" },
  { "SUPER + ALT + C", "Quickshell: Menú de energía" },
  { "SUPER + Tab", "Windows: Siguiente ventana" },
  -- Aplicaciones
  { "SUPER + Return", "Apps: Terminal" },
  { "SUPER + E", "Apps: Gestor de archivos" },
  { "SUPER + T", "Apps: Editor de texto" },
  { "SUPER + W", "Apps: Navegador" },
  { "SUPER + C", "Apps: Calculadora" },
  { "CTRL + SHIFT + Escape", "Apps: Monitor del sistema (btop)" },
  { "SUPER + P", "Apps: Selector de color" },
  { "SUPER + V", "Apps: Historial del portapapeles" },
  { "SUPER + SHIFT + W", "Apps: Fondos de pantalla" },
  { "Print", "Apps: Captura de una región" },
  { "SUPER + Print", "Apps: Captura de pantalla completa" },
  -- Ventanas
  { "SUPER + Q", "Windows: Cerrar ventana" },
  { "SUPER + Escape", "Windows: Forzar cierre (elegir ventana)" },
  { "SUPER + F", "Windows: Pantalla completa" },
  { "SUPER + D", "Windows: Maximizar" },
  { "SUPER + ALT + Space", "Windows: Ventana flotante" },
  { "SUPER + J", "Windows: Cambiar la división" },
  { "SUPER + M", "Windows: Minimizar" },
  { "ALT + Tab", "Windows: Siguiente ventana" },
  { "SUPER + Flechas", "Windows: Cambiar el foco" },
  { "SUPER + SHIFT + Flechas", "Windows: Mover la ventana" },
  { "SUPER + clic izquierdo", "Windows: Mover con el ratón" },
  { "SUPER + clic derecho", "Windows: Cambiar tamaño con el ratón" },
  { "SUPER + Minus / Plus", "Windows: Zoom" },
  -- Espacios de trabajo
  { "SUPER + ALT + 1…0", "Workspaces: Ir al espacio de trabajo" },
  { "SUPER + CTRL + 1…0", "Workspaces: Espacio relativo del monitor" },
  { "SUPER + SHIFT + CTRL + 1…0", "Workspaces: Mover la ventana al espacio" },
  { "SUPER + CTRL + Izq / Der", "Workspaces: Espacio anterior o siguiente" },
  { "SUPER + CTRL + Abajo", "Workspaces: Siguiente espacio vacío" },
  { "SUPER + rueda del ratón", "Workspaces: Cambiar de espacio" },
  { "SUPER + 1 / 2 / 3", "Workspaces: Enfocar el monitor 1, 2 o 3" },
  { "SUPER + S", "Workspaces: Mostrar el espacio especial (dock)" },
  { "SUPER + SHIFT + S", "Workspaces: Enviar al espacio especial" },
  -- Multimedia
  { "XF86AudioRaiseVolume", "Media: Subir volumen" },
  { "XF86AudioLowerVolume", "Media: Bajar volumen" },
  { "XF86AudioMute", "Media: Silenciar" },
  { "XF86AudioMicMute", "Media: Silenciar micrófono" },
  { "XF86AudioPlay", "Media: Reproducir o pausar" },
  { "XF86AudioNext", "Media: Pista siguiente" },
  { "XF86AudioPrev", "Media: Pista anterior" },
  { "XF86MonBrightnessUp", "Media: Más brillo" },
  { "XF86MonBrightnessDown", "Media: Menos brillo" },
}

local function q(t)
  return '"' .. tostring(t):gsub('[%c"\\]', function(c)
    if c == '"' or c == "\\" then return "\\" .. c end
    return string.format("\\u%04x", string.byte(c))
  end) .. '"'
end

local out = {}
for _, f in ipairs(filas) do
  out[#out + 1] = string.format('    {"description": %s, "default": %s, "keys": %s, "fixed": true}', q(f[2]), q(f[1]), q(f[1]))
end
local texto = '{\n  "mod": "SUPER",\n  "binds": [\n' .. table.concat(out, ",\n") .. "\n  ]\n}\n"
local ruta = (os.getenv("XDG_RUNTIME_DIR") or "/tmp") .. "/shiori-shell-keybinds.json"
local fh = io.open(ruta .. ".new", "w")
if fh then
  fh:write(texto)
  fh:close()
  os.rename(ruta .. ".new", ruta)
end
