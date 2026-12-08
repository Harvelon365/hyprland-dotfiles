--------- MAIN CONFIG ---------

--- GLOBAL VARIABLES ---

ModulesHome = "modules."
ScriptsHome = os.getenv("HOME") .. "/.config/hypr/scripts/"
Terminal = "alacritty"
Browser = "zen-browser"
FileManager = "thunar"
Menu = "rofi -config ~/.config/hypr/rofi/config.rasi -show drun"
PowerMenu = "rofi -config ~/.config/hypr/rofi/config.rasi -show p -modi p:'~/.config/hypr/scripts/rofi-power-menu --choices=lockscreen/suspend/rebootinto/reboot/shutdown'"
CalcMenu = "rofi -config ~/.config/hypr/rofi/config.rasi -show calc -modi calc -no-show-match -no-sort"
ScreenshotTool = "hyprshot -m region --freeze"
Waybar = "waybar --config " .. os.getenv("HOME") .. "/.config/hypr/waybar/config.jsonc --style " .. os.getenv("HOME") .. "/.config/hypr/waybar/style.css"
hl.env("PATH", os.getenv("HOME") .. "/.config/hypr/waybar/scripts:" .. os.getenv("PATH"))

--- EXTERNAL MODULES ---

require(ModulesHome .. "startup")
require(ModulesHome .. "appearance")
require(ModulesHome .. "input")
require(ModulesHome .. "keybinds")
require(ModulesHome .. "misc")
require(ModulesHome .. "monitors")
require(ModulesHome .. "windows")
require(ModulesHome .. "workspaces")

--- DEBUG ---

hl.config({
    debug = {
        disable_logs = false
    }
})