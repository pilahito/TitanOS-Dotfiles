-- Window titlebars and buttons (-, maximize, close)

hl.plugin.load("/home/USUARIO/.config/hypr/plugins/hyprbars.so")

hl.config({
    plugin = {
        hyprbars = {
            enabled = true,
            bar_height = 32,
            bar_color = TEMA_BARRA or "rgba(17, 24, 38, 0.92)",
            col = {
                text = "rgba(ffffffff)",
            },
            bar_text_size = 11,
            bar_text_font = "Noto Sans",
            bar_buttons_alignment = "right",
            bar_part_of_window = true,
            bar_precedence_over_border = true,
            bar_padding = 8,
            bar_button_padding = 6,
            on_double_click = [[/usr/bin/hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })']],
        },
    },
})

-- Buttons are added right-to-left: X (close), □ (maximize), - (minimize)
hl.plugin.hyprbars.add_button({
    bg_color = "rgb(e05252)",
    fg_color = "rgb(ffffff)",
    size = 22,
    icon = "×",
    action = "/usr/bin/hyprctl dispatch 'hl.dsp.window.close()'",
})

hl.plugin.hyprbars.add_button({
    bg_color = TEMA_BOTON or "rgb(2e4057)",
    fg_color = "rgb(ffffff)",
    size = 22,
    icon = "□",
    action = [[/usr/bin/hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })']],
})

hl.plugin.hyprbars.add_button({
    bg_color = TEMA_BOTON or "rgb(2e4057)",
    fg_color = "rgb(ffffff)",
    size = 22,
    icon = "−",
    action = "/home/USUARIO/.local/bin/titan-minimizar-ventana",
})

-- Fortnite dibuja sus propios botones; el resto conserva Hyprbars.
hl.window_rule({
    match = { class = "^fortniteclient-win64-shipping[.]exe$" },
    ["hyprbars:no_bar"] = true,
})

-- ChatGPT ya dibuja sus controles de ventana.
hl.window_rule({
    match = { class = "^[Cc]hat[Gg][Pp][Tt]$" },
    ["hyprbars:no_bar"] = true,
})

-- XWayland no aplica el «−» nativo de la ventana ChatGPT.
-- Solo se atiende su botón: la pulsación original pasa a la aplicación.
local function titan_chatgpt_boton_menos(w, punto)
    if not w or not punto or not w.visible or not w.xwayland or w.fullscreen == 2 then return false end
    if type(w.class) ~= "string" or w.class:lower() ~= "chatgpt" then return false end
    local derecha = w.at.x + w.size.x - punto.x
    local arriba = punto.y - w.at.y
    if derecha < 66 or derecha > 84 or arriba < 5 or arriba > 27 then return false end
    local direccion = w.address
    if type(direccion) ~= "string" or not direccion:match("^0x[%da-f]+$") then return false end
    hl.exec_cmd("/home/USUARIO/.local/bin/titan-minimizar-ventana --ventana " .. direccion)
    return true
end
hl.bind("mouse:272", function()
    titan_chatgpt_boton_menos(hl.get_active_window(), hl.get_cursor_pos())
end, { release = true, non_consuming = true })

-- XClicker ES dibuja su propia barra (GTK_CSD=1 en su iniciar.fish): mover y cerrar los
-- gestiona la app, y su «−» lo recoge titan-minimizar-x11. Hyprbars no recibe clics en XWayland.
hl.window_rule({
    match = { class = "^[Xx]clicker-es$" },
    ["hyprbars:no_bar"] = true,
})
