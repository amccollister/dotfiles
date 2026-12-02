--- WINDOWS AND WORKSPACES ---

-- noctalia settings
hl.layer_rule({ match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" }, no_anim = true })
hl.window_rule({ match = { class = "dev.noctalia.Noctalia" }, float = true, size = "monitor_w*0.5625 monitor_h*0.85" })
hl.layer_rule({ match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" }, blur = true, blur_popups = true, ignore_alpha = 0.5 })

-- Assign programs to specific workspaces
hl.window_rule({ match = { class = "steam", },       workspace = 1, no_initial_focus = true, float = false })
hl.window_rule({ match = { class = "spotify", },     workspace = 1, no_initial_focus = true})
hl.window_rule({ match = { class = "vesktop", },     workspace = 5, no_initial_focus = true})
hl.window_rule({ match = { class = "md.Obsidian", }, workspace = 6, no_initial_focus = true})

-- Kitty Special Workspace Rules
-- hl.workspace_rule({ workspace = "special:kitty_drop", on_created_empty = "[float] kitty --session ~/.config/kitty/drop.kitty-session --class dropcat" })
hl.workspace_rule({ workspace = "special:kitty_drop" })
hl.on("workspace.created", function(ws)
    if ws.name == "special:kitty_drop" and ws.is_empty then
        hl.exec_cmd("[float] kitty --session ~/.config/kitty/drop.kitty-session --class dropcat")
    end
end)

hl.window_rule({ match = { workspace = "special:kitty_drop", class = "dropcat" }, move = { "monitor_w * 0.005", "monitor_h * 0.01" }, size = { "monitor_w * 0.99", "monitor_h * 0.5" } })
hl.window_rule({ match = { workspace = "special:kitty_drop", class = "negative:dropcat" }, workspace = "e+0", }) -- don't open other programs in the special workspace

-- Ignore maximize requests from all apps. You'll probably like this.
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland
hl.window_rule({ match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false, }, no_focus = true })


