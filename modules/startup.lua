--------- AUTOSTART ---------

hl.on("hyprland.start", function ()
    hl.exec_cmd(Terminal)
    hl.exec_cmd(Waybar)
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("syncthing --no-browser")
    hl.exec_cmd("shairport-sync")
    hl.exec_cmd("hyprctl setcursor Posy_Cursor_Black 24")
    hl.exec_cmd("systemctl start --user dunst --config " .. os.getenv("HOME") .. "/.config/hypr/dunst/dunstrc")
    hl.exec_cmd("/bin/bash -c 'while true; do sleep 10m; timeout 30 thunderbird --headless; done'")
end)

--------- ENVIRONMENT VARIABLES ---------

hl.env("HYPRCURSOR_THEME", "Posy_Cursor_Black")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRSHOT_DIR", "/home/harvelon/Documents/Screenshots")