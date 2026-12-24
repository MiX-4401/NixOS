-- Shell functions
hl.bind("SUPER + L", hl.dsp.exec_cmd("noctalia msg lock"))                                  -- Lock computer
hl.bind("SUPER + M", hl.dsp.exec_cmd("noctalia msg logout"))                                -- Logout computer
hl.bind("SUPER + SHIFT + L + S", hl.dsp.exec_cmd("noctalia msg reboot-uefi"))               -- Logout and suspend
hl.bind("SUPER + SHIFT + L + M", hl.dsp.exec_cmd("noctalia msg reboot-uefi"))               -- Reboot to UEFI settings
hl.bind("SUPER + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"))                     -- Screenshot region
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))         -- Screenshot fullscreen
hl.bind("SUPER + SHIFT + S + A", hl.dsp.exec_cmd("noctalia msg screenshot-annotate"))       -- Screenshot with annotation
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("noctalia msg annotate"))                      -- Live annotation
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("noctalia msg bar-toggle"))                    -- Toggle bar

-- Window navigation/managemnet
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher hold"))                  -- Noctalia/Hyprland envoke alt-tab behaviour (forward)
hl.bind("ALT + SHIFT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher hold reverse"))  -- Noctalia/Hyprland envoke alt-tab behaviour (reverse)
hl.bind("SUPER + Q", hl.dsp.window.close())                                                 -- Hyprland close focused window
hl.bind("SUPER + SHIFT + Q", hl.dsp.window.kill())                                          -- Hyprland kill focused window
hl.bind("SUPER + F", hl.dsp.window.fullscreen())                                            -- Hyprland fullscreen focused window
hl.bind("SUPER + V", hl.dsp.window.float())                                                 -- Hyprland float focused window
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })                      -- Hyprland move focused window
hl.bind("SUPER + SHIFT + mouse:272", hl.dsp.window.resize(), { mouse = true })               -- Hyprland resize focused window
hl.bind("SUPER + UP", hl.dsp.focus({ direction = "up" }))                                   -- Hyprland focus up
hl.bind("SUPER + DOWN", hl.dsp.focus({ direction = "down" }))                               -- Hyprland focus down
hl.bind("SUPER + LEFT", hl.dsp.focus({ direction = "left" }))                               -- Hyprland focus left
hl.bind("SUPER + RIGHT", hl.dsp.focus({ direction = "right" }))                             -- Hyprland focus right
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = "1" }))                                     -- Hyprland change workspace 1 .. 9
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = "2" }))                                     
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = "3" }))                                     
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = "4" }))                                     
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = "5" }))                                     
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = "6" }))                                     
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = "7" }))                                     
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = "8" }))                                     
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = "9" }))
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = "1", follow = true }))        -- Hyprland move focused window to workspace 1 .. 9
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = "2", follow = true }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = "3", follow = true }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = "4", follow = true }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = "5", follow = true }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = "6", follow = true }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = "7", follow = true }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = "8", follow = true }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = "9", follow = true }))                                

-- Function keys
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"))               -- Function key for increasing brightness
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"))           -- Function key for decreasing brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"))                  -- Function key for increasing volume
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"))                -- Function key for decreasing volume
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"))                       -- Function key for muting  volume
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("noctalia msg mic-mute"))                       -- Function key for muting microphone
hl.bind("XF86WLAN", hl.dsp.exec_cmd("noctalia msg wifi-toggle"))                            -- Function key for toggleing wifi radio
hl.bind("XF86Bluetooth", hl.dsp.exec_cmd("noctalia msg bluetooth-toggle"))                  -- Function key for toggleing bluetooth
hl.bind("XF86Tools", hl.dsp.exec_cmd("noctalia msg settings-open"))                         -- Function key for opening settings
hl.bind("XF86Favorites", hl.dsp.exec_cmd("noctalia msg nightlight-toggle"))                 -- Function key for toggeling nightlight

-- Primary programs
hl.bind("SUPER + T", hl.dsp.exec_cmd("kitty"))                                              -- Open terminal
hl.bind("SUPER + E", hl.dsp.exec_cmd("kitty yazi"))                                         -- Open terminal, filemanager
hl.bind("SUPER + C", hl.dsp.exec_cmd("kitty systemd-manager-tui"))                          -- Open terminal, systemd manager
hl.bind("SUPER + SHIFT + ESCAPE", hl.dsp.exec_cmd("kitty btop"))                            -- Open terminal, resource manager
hl.bind("SUPER + B", hl.dsp.exec_cmd("zen"))                                                -- Open browser

-- Alternative programs
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd("kitty superfile"))
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("noctalia msg color-pick"))                    -- Open terminal, Noctalia colour picker