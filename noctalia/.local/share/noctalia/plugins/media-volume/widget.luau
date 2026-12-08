local script = noctalia.pluginDir() .. "/vol.sh"

local function refresh(change)
  local p = noctalia.mediaPlayer()
  if not p or p.status ~= "Playing" then
    barWidget.setVisible(false)
    return
  end
  barWidget.setVisible(true)

  local bus = p.busName:match("MediaPlayer2%.([^%.]+)") or ""
  local args = { "sh", script, tostring(change or 0), p.identity, p.desktopEntry, bus }
  noctalia.runAsync(args, function(result)
    local v = tonumber((result.stdout:gsub("%s+", "")))
    barWidget.setText(v and (v .. "%") or "n/a")
    barWidget.setTooltip(p.identity)
  end)
end

function update()
  noctalia.setUpdateInterval(500)
  barWidget.setGlyph("music")
  refresh()
end

function onScroll(axis, steps)
  if axis == "vertical" then refresh(steps < 0 and 5 or -5) end
end