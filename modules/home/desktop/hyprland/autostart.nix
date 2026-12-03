# modules/home/desktop/hyprland/autostart.nix — startup commands
{ theme, mkLuaInline }:
{
  on = {
    _args = [
      "hyprland.start"
      (mkLuaInline ''
        function()
          hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
          hl.exec_cmd("hyprctl setcursor ${theme.cursor.name} ${toString theme.cursor.size}")
          hl.exec_cmd("waybar")
          hl.exec_cmd("hyprpaper")
          hl.exec_cmd("walt random")
        end
      '')
    ];
  };
}
