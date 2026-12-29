-- Migrated from ~/.tmux.conf (prefix ctrl+a)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })

-- tmux default splits: C-a % (side by side), C-a " (stacked)
rex.bind("ctrl+a>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+a>shift+'", "pane.split", { direction = "down" })

-- tmux windows are Rex tabs
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>shift+7", "client.tab.close") -- C-a &

rex.bind("ctrl+a>x", "pane.close")
