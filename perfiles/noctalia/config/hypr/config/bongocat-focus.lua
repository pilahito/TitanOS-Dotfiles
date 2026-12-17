-- Capa visual: impide que el lienzo transparente de Bongo robe el teclado.
-- Solo se habilita el foco al pedir expresamente usar el menú.
local guardia = hl.window_rule({
    name = "bongocat-foco-visual",
    match = { class = "^(BongoCat[.]x86_64|steam_app_3419430)$", title = "^BongoCat$", xwayland = true },
    no_focus = true,
    no_follow_mouse = true,
})

hl.bind("SUPER + CTRL + B", function()
    local visual = not guardia:is_enabled()
    guardia:set_enabled(visual)
    if visual then
        hl.exec_cmd("notify-send 'Bongo Cat' 'Modo visual: el gato no toma el foco.'")
    else
        hl.exec_cmd("notify-send 'Bongo Cat' 'Modo menú: haz clic en el gato. Repite el atajo para volver al modo visual.'")
    end
end, { description = "Bongo Cat: alternar modo visual y menú" })
