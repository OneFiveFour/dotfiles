-- Monitorregeln aus nwg-displays.
require("monitors")

-- Einheitliches Dwindle-Layout; bisherige Abstaende und Rahmen beibehalten.
hl.config({
    general = {
        layout = "dwindle",
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
    },
    dwindle = {
        preserve_split = true,
    },
})

-- HYPER = CTRL + SUPER + ALT (Caps Lock).
-- Buchstaben-Workspaces ohne Monitor-Suffixe.
for code = string.byte("A"), string.byte("Z") do
    local workspace = "name:" .. string.char(code)
    hl.bind("CTRL + SUPER + ALT + " .. string.char(code),
        hl.dsp.focus({ workspace = workspace }))
    hl.bind("CTRL + SUPER + ALT + SHIFT + " .. string.char(code),
        hl.dsp.window.move({ workspace = workspace, follow = false }))
end

-- Normale Richtungssteuerung fuer Fokus und Fensterverschiebung.
for _, direction in ipairs({ "left", "right", "up", "down" }) do
    hl.bind("CTRL + SUPER + ALT + " .. direction,
        hl.dsp.focus({ direction = direction }))
    hl.bind("CTRL + SUPER + ALT + SHIFT + " .. direction,
        hl.dsp.window.move({ direction = direction }))
end

-- Aktives Fenster schliessen: HYPER + Leertaste.
hl.bind("CTRL + SUPER + ALT + space", hl.dsp.window.close())
