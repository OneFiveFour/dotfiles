-- Monitorregeln aus nwg-displays.
require("monitors")

-- Tiling-Einstellungen aus der mitgelieferten Hyprland-Konfiguration.
hl.config({
    general = {
        layout = "dwindle",
        gaps_in = 5,
        gaps_out = 20,
        border_size = 2,
        resize_on_border = false,
    },
    dwindle = {
        preserve_split = true,
    },
})

-- HYPER = CTRL + SUPER + ALT. Bei nummerierten Workspaces steht 0 fuer 10.
local hyper = "CTRL + SUPER + ALT"
local workspace_count = 10
for workspace = 1, workspace_count do
    local key = workspace % 10
    hl.bind(hyper .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
    hl.bind(hyper .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

local function set_workspace_slide(style)
    hl.animation({ leaf = "workspaces", enabled = true, speed = 8, bezier = "default", style = style })
end

local function cycle_workspace(step)
    local occupied = {}
    for _, workspace in ipairs(hl.get_workspaces()) do
        if workspace.id and workspace.windows > 0 then
            occupied[workspace.id] = true
        end
    end

    local active_workspace = hl.get_active_workspace()
    local current = active_workspace and active_workspace.id
    if not current or current < 1 or current > workspace_count then
        current = step == 1 and 0 or workspace_count + 1
    end

    for offset = 1, workspace_count do
        local target = (current - 1 + step * offset) % workspace_count + 1
        if occupied[target] and target ~= current then
            -- Der Richtungszusatz bestimmt, von welcher Seite der Workspace kommt.
            set_workspace_slide(step == 1 and "slide right" or "slide left")
            hl.dispatch(hl.dsp.focus({ workspace = target }))
            set_workspace_slide("slide")
            return
        end
    end
end

hl.bind(hyper .. " + left", function () cycle_workspace(-1) end)
hl.bind(hyper .. " + right", function () cycle_workspace(1) end)

-- Standard-Tastenkuerzel fuer Fenster-Layout und Fokus.
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("SUPER + slash", hl.dsp.layout("togglesplit"))

for _, direction in ipairs({ "left", "right", "up", "down" }) do
    hl.bind("SUPER + " .. direction,
        hl.dsp.focus({ direction = direction }))
end

-- Zum naechsten Fenster auf dem aktuellen Workspace wechseln und es nach vorne holen.
hl.bind("SUPER + Tab", function ()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

-- Fenster mit Super und linker oder rechter Maustaste ziehen.
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Aktives Fenster schliessen.
hl.bind("SUPER + space", hl.dsp.window.close())
