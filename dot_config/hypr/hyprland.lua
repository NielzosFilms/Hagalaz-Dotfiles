-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Cursor theme. When changing it, also run: gsettings set org.gnome.desktop.interface cursor-theme '<name>'
-- and update Inherits= in ~/.local/share/icons/default/index.theme, plus gtk-cursor-theme-name/size
-- in ~/.config/gtk-3.0/settings.ini and ~/.config/gtk-4.0/settings.ini (used by Spotify and other XWayland apps)
hl.env("XCURSOR_THEME", "Skyrim")
hl.env("XCURSOR_SIZE", "32")
hl.env("HYPRCURSOR_SIZE", "32")

-- Always float KeePassXC and hide it from screen sharing (native Wayland app id and XWayland class).
o.window("^(org\\.keepassxc\\.KeePassXC|[kK]ee[pP]ass[xX][cC])$", { no_screen_share = true, tag = "+floating-window" })
