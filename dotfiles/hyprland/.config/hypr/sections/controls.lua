--- INPUT ---
hl.config({
    input = {
        kb_layout                   = "us",
        follow_mouse                = 2,    -- Focus only changes on a mouse click
        float_switch_override_focus = 0,
        special_fallthrough         = true, -- Interesting interaction with the blur
        sensitivity                 = -1,   -- -1.0 - 1.0, 0 means no modification.
        touchpad = {
            natural_scroll          = true,
        },
    },
})

hl.device({
    name        = "syna30b7:00-06cb:ce19-touchpad",
    sensitivity = 0,
})

--- KEYBINDS ---
local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local ipc = "noctalia msg "

-- DIY dropdown terminal -- See window/workspace rules for more info
hl.bind(mainMod .. " + Escape", hl.dsp.workspace.toggle_special("kitty_drop"))

-- Primary keybinds -- see https://wiki.hypr.land/Configuring/Binds
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind("ALT" .. " + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("luciole"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(ipc .. "session lock"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + V", hl.dsp.layout("togglesplit")) -- dwindle?
hl.bind(mainMod .. " + G", hl.dsp.window.pseudo())       -- dwindle?

-- SHIFT keybinds
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(ipc .. "screenshot-region"))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize({ keep_aspect_ratio = false }), { mouse = true })
hl.bind(mainMod .. " + SHIFT + mouse:273", hl.dsp.window.resize({ keep_aspect_ratio = true }), { mouse = true})

-- Assign workspaces to number keys
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- laptop multimedia keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(ipc .. "volume-up"))
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(ipc .. "volume-down"))
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(ipc .. "volume-mute"))
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(ipc .. "brightness-up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"))

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
