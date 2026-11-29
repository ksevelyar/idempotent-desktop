hl.monitor({ output = "DP-3", mode = "2560x1440", position = "0x0", scale = 1.25 })

local function start_waybar()
  hl.exec_cmd("pkill -9 waybar; waybar -c ~/.config/waybar/config-bottom & waybar -c ~/.config/waybar/config-top &")
end

hl.on("hyprland.start", function()
  start_waybar()
  hl.exec_cmd("hypridle")
  hl.exec_cmd("sunsetr")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wpaperd -d")
end)
hl.on("config.reloaded", start_waybar)

hl.config({
  decoration = { rounding = 4, dim_special = 0.3 },
  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 1,
    col = {
      active_border = { colors = { "rgba(505050ee)", "rgba(151515ee)" }, angle = 45 },
      inactive_border = "rgba(252525aa)",
    },
    resize_on_border = false,
    layout = "master",
  },
  input = {
    kb_layout = "us,ru",
    kb_options = "grp:caps_toggle,grp:alt_shift_toggle,grp_led:caps",
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = { natural_scroll = false, tap_to_click = true },
  },
  misc = {
    disable_hyprland_logo = true,
    force_default_wallpaper = 0,
    mouse_move_enables_dpms = true,
    key_press_enables_dpms = true,
  },
  ecosystem = { no_update_news = true, no_donation_nag = true },
  animations = { enabled = false },
  xwayland = { force_zero_scaling = true },
})

local workspace_names = { "w1", "e1", "b1", "w2", "e2", "b2", "im", "ch", "nt", "*" }
for workspace_number, workspace_name in ipairs(workspace_names) do
  hl.workspace_rule({ workspace = tostring(workspace_number), default_name = workspace_name, persistent = true })
end

local workspace_programs = {
  ["special:bluetooth"] = "blueman-manager",
  ["special:nemo"] = "nemo",
  ["special:spotify"] = "spotify",
  ["special:notes"] = "alacritty -e nvim ~/notes/tmp.md",
  ["special:pulseaudio"] = "pavucontrol",
}
hl.on("workspace.created", function(workspace)
  local program = workspace_programs[workspace.addressable_name]
  if program and workspace.is_empty then
    hl.exec_cmd(program, { workspace = workspace.addressable_name .. " silent" })
  end
end)

local scratchpad_positions = {
  "0 (monitor_h/2)",
  "(monitor_w/2) (monitor_h/2)",
  "0 26",
  "(monitor_w/2) 26",
}
for number, position in ipairs(scratchpad_positions) do
  hl.window_rule({
    name = "alacritty-" .. number,
    match = { class = "alacritty-" .. number },
    float = true,
    size = "(monitor_w*0.5) (monitor_h*0.5-26)",
    move = position,
  })
end
hl.window_rule({
  name = "notes",
  match = { class = "notes" },
  float = true,
  size = "(monitor_w*0.8) (monitor_h*0.8)",
  move = "(monitor_w*0.1) (monitor_h*0.1)",
})

local function toggle_scratchpad(window_class, command)
  local active_workspace = hl.get_active_workspace()
  for _, window in ipairs(hl.get_windows()) do
    if window.class == window_class then
      local destination = active_workspace.addressable_name
      if window.workspace.id == active_workspace.id then
        destination = "special:scratchpads"
      end
      hl.dispatch(hl.dsp.window.move({ window = "address:" .. window.address, workspace = destination, follow = false }))
      if destination ~= "special:scratchpads" then
        hl.dispatch(hl.dsp.focus({ window = "address:" .. window.address }))
      end
      return
    end
  end
  hl.exec_cmd(command)
end

for number = 1, 4 do
  hl.bind("F" .. number, function()
    toggle_scratchpad("alacritty-" .. number, "alacritty --class alacritty-" .. number)
  end)
end
hl.bind("SUPER + N", function() toggle_scratchpad("notes", "alacritty --class notes -e nvim ~/notes/tmp.md") end)
hl.bind("SUPER + M", hl.dsp.workspace.toggle_special("spotify"))
hl.bind("F7", hl.dsp.workspace.toggle_special("bluetooth"))
hl.bind("F8", hl.dsp.workspace.toggle_special("pulseaudio"))
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("nemo"))

hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + O", hl.dsp.exec_cmd("systemctl suspend"))
hl.bind("Super_R", hl.dsp.exec_cmd("rofi -show drun --matching fuzzy"), { release = true })
hl.bind("Super_L", hl.dsp.exec_cmd("rofi -show drun --matching fuzzy"), { release = true })
hl.bind("SUPER + Z", hl.dsp.exec_cmd("rofimoji"))
hl.bind("SUPER + T", hl.dsp.exec_cmd("Telegram"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("alacritty"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -display-columns 2 | cliphist decode | wl-copy"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox -P work --new-instance"))
hl.bind("SUPER + Y", hl.dsp.exec_cmd("firefox -P chill --new-instance"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("alacritty --class nvim -e fish -c nvim"))
hl.bind("SUPER + PRINT", hl.dsp.exec_cmd("grim ~/screenshots/$(date +%Y-%m-%d-%H-%M-%S)-full.png"))
hl.bind("SUPER + PRINT", hl.dsp.exec_cmd([[grim -g "$(slurp)" ~/screenshots/$(date +%Y-%m-%d-%H-%M-%S)-region.png]]))
hl.bind("SUPER + DELETE", hl.dsp.exec_cmd([[grim -g "$(slurp)" ~/screenshots/$(date +%Y-%m-%d-%H-%M-%S)-region.png]]))
hl.bind("CTRL + PRINT", hl.dsp.exec_cmd([[hyprctl clients -j | jq -r '.[] | "\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"' | slurp -r | grim -g - ~/screenshots/$(date +%Y-%m-%d-%H-%M-%S)-window.png]]))
hl.bind("SUPER + K", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind("SUPER + CTRL + H", hl.dsp.exec_cmd("systemctl poweroff"))
hl.bind("SUPER + CTRL + R", hl.dsp.reload_config())

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("sound-volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("sound-volume-down"))
hl.bind("SUPER + Page_Up", hl.dsp.exec_cmd("sound-volume-up"))
hl.bind("SUPER + Page_Down", hl.dsp.exec_cmd("sound-volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +10%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"))

for workspace_number = 1, 10 do
  local key = tostring(workspace_number % 10)
  hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = workspace_number }))
  hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace_number, follow = false }))
end
hl.bind("SUPER + U", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + SHIFT + Right", hl.dsp.window.resize({ x = 40, y = 0, relative = true }))
hl.bind("SUPER + SHIFT + Left", hl.dsp.window.resize({ x = -40, y = 0, relative = true }))
for _, direction in ipairs({ "left", "right", "up", "down" }) do
  hl.bind("SUPER + " .. direction, hl.dsp.focus({ direction = direction }))
end
hl.bind("SUPER + CTRL + Right", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + CTRL + Left", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind("SUPER + SPACE", hl.dsp.layout("cyclenext"))
hl.bind("SUPER + R", hl.dsp.focus({ workspace = "previous" }))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("SUPER + F12", hl.dsp.submap("rustdesk_passthrough"))
hl.define_submap("rustdesk_passthrough", function()
  hl.bind("F12", hl.dsp.submap("reset"))
end)
