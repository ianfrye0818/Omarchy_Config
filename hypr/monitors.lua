
-- Monitor layout is toggled by ~/.local/bin/omarchy-toggle-monitor-layout
-- (bound to SUPER CTRL ALT + M), which writes the chosen layout name here
-- and runs `hyprctl reload` to re-apply this whole file.
local state_file = os.getenv("HOME") .. "/.local/state/omarchy/monitor-layout"

local function read_layout()
  local f = io.open(state_file, "r")
  if not f then return "left-to-right" end
  local layout = f:read("*l")
  f:close()
  return layout or "left-to-right"
end

local layout = read_layout()

if layout == "bottom" then
  -- Bottom Layout
  hl.monitor({ output='desc:LG Electronics LG HDR 4K 409NTNH5B719', mode='2560x1440@60', position='0x0', scale=1.0})
  hl.monitor({ output='desc:LG Electronics LG HDR 4K 406NTXRAP746', mode='2560x1440@60', position='2560x0', scale=1.0})
  hl.monitor({ output='eDP-1', mode='1920x1200@60', position='1920x1440', scale=1.0})
else
  -- Left to right Layout
  hl.monitor({ output='eDP-1', mode='1920x1200@60', position='0x0', scale=1.0})
  hl.monitor({ output='desc:LG Electronics LG HDR 4K 406NTXRAP746', mode='2560x1440@60', position='-2560x0', scale=1.0})
  hl.monitor({ output='desc:LG Electronics LG HDR 4K 409NTNH5B719', mode='2560x1440@60', position='-5120x0', scale=1.0})
end

-- Pin workspaces 1/2/3 to fixed monitors by output identifier, so they land
-- on the same physical monitor regardless of which layout above is active.
hl.workspace_rule({ workspace = "1", monitor = "eDP-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "desc:LG Electronics LG HDR 4K 406NTXRAP746", default = true, persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "desc:LG Electronics LG HDR 4K 409NTNH5B719", default = true, persistent = true })
