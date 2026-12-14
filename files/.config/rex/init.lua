-- Migrated to Rex from zellij (~/.config/zellij/config.kdl).
-- cmd+k kept as Rex default (session.switch).

rex.action{
  name  = "then_normal",
  title = "Run an action and return to normal mode",
  args  = { action = "string", args = "object?" },
  run   = function(ctx, args)
    rex.client.queue(args.action, args.args or {})
    rex.client.queue("client.mode.exit_all")
  end,
}

-- Exclusive modes (stay active until returning to normal mode)
for _, mode in ipairs({ "pane", "tab", "resize", "move", "scroll", "tmux" }) do
  rex.mode(mode, { exclusive = true })
end

-- Helper to bind a key across multiple modes ("" = normal / no mode)
local function bind_modes(modes, key, action, args)
  for _, mode in ipairs(modes) do
    local full_key = mode == "" and key or (mode .. "/" .. key)
    if args ~= nil then
      rex.bind(full_key, action, args)
    else
      rex.bind(full_key, action)
    end
  end
end

local all_unlocked = { "", "pane", "tab", "resize", "move", "scroll", "tmux" }

-- locked mode
rex.bind("locked/ctrl+g", "client.mode.exit_all")

-- shared_except "locked"
bind_modes(all_unlocked, "alt+left",  "pane.focus",      { direction = "left" })
bind_modes(all_unlocked, "alt+down",  "pane.focus",      { direction = "down" })
bind_modes(all_unlocked, "alt+up",    "pane.focus",      { direction = "up" })
bind_modes(all_unlocked, "alt+right", "pane.focus",      { direction = "right" })
bind_modes(all_unlocked, "ctrl+g",    "client.mode.enter", { name = "locked" })
bind_modes(all_unlocked, "alt+h",     "pane.focus",      { direction = "left" })
bind_modes(all_unlocked, "alt+i",     "client.tab.move", { direction = "backward" })
bind_modes(all_unlocked, "alt+j",     "pane.focus",      { direction = "down" })
bind_modes(all_unlocked, "alt+k",     "pane.focus",      { direction = "up" })
bind_modes(all_unlocked, "alt+l",     "pane.focus",      { direction = "right" })
bind_modes(all_unlocked, "alt+n",     "pane.split",      { direction = "auto" })
bind_modes(all_unlocked, "alt+o",     "client.tab.move", { direction = "forward" })

-- Mode entry bindings (shared_except)
bind_modes({ "", "pane", "tab", "resize", "scroll", "tmux" }, "ctrl+h", "client.mode.enter", { name = "move" })
bind_modes({ "", "pane", "tab", "resize", "move" },           "ctrl+b", "client.mode.enter", { name = "tmux" })
bind_modes({ "", "pane", "tab", "resize", "move", "tmux" },   "ctrl+s", "client.mode.enter", { name = "scroll" })
bind_modes({ "", "pane", "resize", "move", "scroll", "tmux" },"ctrl+t", "client.mode.enter", { name = "tab" })
bind_modes({ "", "tab", "resize", "move", "scroll", "tmux" }, "ctrl+p", "client.mode.enter", { name = "pane" })
bind_modes({ "", "pane", "tab", "move", "scroll", "tmux" },   "ctrl+n", "client.mode.enter", { name = "resize" })

-- Mode exit bindings (shared_except "normal" "locked" ...)
bind_modes({ "pane", "tab", "resize", "move", "scroll", "tmux" }, "enter", "client.mode.exit_all")
bind_modes({ "pane", "tab", "resize", "move", "scroll", "tmux" }, "esc",   "client.mode.exit_all")

-- pane mode
rex.bind("pane/left",   "pane.focus", { direction = "left" })
rex.bind("pane/down",   "pane.focus", { direction = "down" })
rex.bind("pane/up",     "pane.focus", { direction = "up" })
rex.bind("pane/right",  "pane.focus", { direction = "right" })
rex.bind("pane/c",      "then_normal", { action = "pane.rename" })
rex.bind("pane/d",      "then_normal", { action = "pane.split", args = { direction = "down" } })
rex.bind("pane/f",      "then_normal", { action = "pane.zoom" })
rex.bind("pane/h",      "pane.focus", { direction = "left" })
rex.bind("pane/j",      "pane.focus", { direction = "down" })
rex.bind("pane/k",      "pane.focus", { direction = "up" })
rex.bind("pane/l",      "pane.focus", { direction = "right" })
rex.bind("pane/n",      "then_normal", { action = "pane.split", args = { direction = "auto" } })
rex.bind("pane/p",      "pane.focus_next")
rex.bind("pane/ctrl+p", "client.mode.exit_all")
rex.bind("pane/r",      "then_normal", { action = "pane.split", args = { direction = "right" } })
rex.bind("pane/x",      "then_normal", { action = "pane.close" })

-- tab mode
rex.bind("tab/left",   "client.tab.previous")
rex.bind("tab/down",   "client.tab.next")
rex.bind("tab/up",     "client.tab.previous")
rex.bind("tab/right",  "client.tab.next")
for i = 1, 9 do
  rex.bind("tab/" .. tostring(i), "then_normal", { action = "client.tab.goto", args = { index = i } })
end
rex.bind("tab/b",      "then_normal", { action = "pane.move_to_new_tab" })
rex.bind("tab/h",      "client.tab.previous")
rex.bind("tab/j",      "client.tab.next")
rex.bind("tab/k",      "client.tab.previous")
rex.bind("tab/l",      "client.tab.next")
rex.bind("tab/n",      "then_normal", { action = "client.tab.new" })
rex.bind("tab/r",      "then_normal", { action = "client.tab.rename" })
rex.bind("tab/ctrl+t", "client.mode.exit_all")
rex.bind("tab/x",      "then_normal", { action = "client.tab.close" })

-- resize mode
rex.bind("resize/left",    "pane.resize", { direction = "left" })
rex.bind("resize/down",    "pane.resize", { direction = "down" })
rex.bind("resize/up",      "pane.resize", { direction = "up" })
rex.bind("resize/right",   "pane.resize", { direction = "right" })
rex.bind("resize/shift+h", "pane.resize", { direction = "right" })
rex.bind("resize/shift+j", "pane.resize", { direction = "up" })
rex.bind("resize/shift+k", "pane.resize", { direction = "down" })
rex.bind("resize/shift+l", "pane.resize", { direction = "left" })
rex.bind("resize/h",       "pane.resize", { direction = "left" })
rex.bind("resize/j",       "pane.resize", { direction = "down" })
rex.bind("resize/k",       "pane.resize", { direction = "up" })
rex.bind("resize/l",       "pane.resize", { direction = "right" })
rex.bind("resize/ctrl+n",  "client.mode.exit_all")

-- move mode
rex.bind("move/left",   "pane.move", { direction = "left" })
rex.bind("move/down",   "pane.move", { direction = "down" })
rex.bind("move/up",     "pane.move", { direction = "up" })
rex.bind("move/right",  "pane.move", { direction = "right" })
rex.bind("move/h",      "pane.move", { direction = "left" })
rex.bind("move/ctrl+h", "client.mode.exit_all")
rex.bind("move/j",      "pane.move", { direction = "down" })
rex.bind("move/k",      "pane.move", { direction = "up" })
rex.bind("move/l",      "pane.move", { direction = "right" })

-- scroll mode
rex.bind("scroll/pagedown", "client.scroll.page_down")
rex.bind("scroll/pageup",   "client.scroll.page_up")
rex.bind("scroll/left",     "client.scroll.page_up")
rex.bind("scroll/down",     "client.scroll.lines", { count = 1 })
rex.bind("scroll/up",       "client.scroll.lines", { count = -1 })
rex.bind("scroll/right",    "client.scroll.page_down")
rex.bind("scroll/ctrl+b",   "client.scroll.page_up")
rex.bind("scroll/ctrl+c",   "then_normal", { action = "client.scroll.bottom" })
rex.bind("scroll/d",        "client.scroll.pages", { count = 0.5 })
rex.bind("scroll/ctrl+f",   "client.scroll.page_down")
rex.bind("scroll/h",        "client.scroll.page_up")
rex.bind("scroll/j",        "client.scroll.lines", { count = 1 })
rex.bind("scroll/k",        "client.scroll.lines", { count = -1 })
rex.bind("scroll/l",        "client.scroll.page_down")
rex.bind("scroll/ctrl+s",   "client.mode.exit_all")
rex.bind("scroll/u",        "client.scroll.pages", { count = -0.5 })

-- tmux mode
rex.bind("tmux/left",    "then_normal", { action = "pane.focus", args = { direction = "left" } })
rex.bind("tmux/down",    "then_normal", { action = "pane.focus", args = { direction = "down" } })
rex.bind("tmux/up",      "then_normal", { action = "pane.focus", args = { direction = "up" } })
rex.bind("tmux/right",   "then_normal", { action = "pane.focus", args = { direction = "right" } })
rex.bind("tmux/shift+'", "then_normal", { action = "pane.split", args = { direction = "down" } })
rex.bind("tmux/shift+5", "then_normal", { action = "pane.split", args = { direction = "right" } })
rex.bind("tmux/,",       "then_normal", { action = "client.tab.rename" })
rex.bind("tmux/[",       "client.mode.enter", { name = "scroll" })
rex.bind("tmux/ctrl+b",  "then_normal", { action = "pane.send_key", args = { key = "ctrl+b" } })
rex.bind("tmux/c",       "then_normal", { action = "client.tab.new" })
rex.bind("tmux/h",       "then_normal", { action = "pane.focus", args = { direction = "left" } })
rex.bind("tmux/j",       "then_normal", { action = "pane.focus", args = { direction = "down" } })
rex.bind("tmux/k",       "then_normal", { action = "pane.focus", args = { direction = "up" } })
rex.bind("tmux/l",       "then_normal", { action = "pane.focus", args = { direction = "right" } })
rex.bind("tmux/n",       "then_normal", { action = "client.tab.next" })
rex.bind("tmux/o",       "pane.focus_next")
rex.bind("tmux/p",       "then_normal", { action = "client.tab.previous" })
rex.bind("tmux/x",       "then_normal", { action = "pane.close" })
rex.bind("tmux/z",       "then_normal", { action = "pane.zoom" })
