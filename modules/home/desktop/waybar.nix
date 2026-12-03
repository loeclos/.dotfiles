{
  lib,
  osConfig,
  theme,
  ...
}:

let
  isLaptop = osConfig.networking.hostName == "laptop";
in
{
  programs.waybar = {
    enable = true;

    style =
      builtins.replaceStrings
        [
          "__BG__"
          "__BG_ALT__"
          "__FG__"
          "__FG_ALT__"
          "__RED__"
          "__GREEN__"
          "__YELLOW__"
          "__BLUE__"
          "__PURPLE__"
          "__AQUA__"
          "__MUTED__"
          "__ORANGE__"
          "__GRAY__"
          "__BRIGHT_RED__"
          "__BRIGHT_GREEN__"
          "__BRIGHT_YELLOW__"
          "__BRIGHT_BLUE__"
          "__BRIGHT_PURPLE__"
          "__BRIGHT_AQUA__"
        ]
        [
          theme.palette.bg
          theme.palette.bgAlt
          theme.palette.fg
          theme.palette.fgAlt
          theme.palette.red
          theme.palette.green
          theme.palette.yellow
          theme.palette.blue
          theme.palette.purple
          theme.palette.aqua
          theme.palette.muted
          theme.palette.orange
          theme.palette.gray
          theme.palette.brightRed
          theme.palette.brightGreen
          theme.palette.brightYellow
          theme.palette.brightBlue
          theme.palette.brightPurple
          theme.palette.brightAqua
        ]
        (builtins.readFile ./waybar.css);

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        margin-top = 0;
        margin-bottom = 0;
        spacing = 0;
        height = 0; # auto height when set to 0

        modules-left = [
          "hyprland/workspaces"
          "custom/separator"
        ];

        modules-center = [
          "mpris"
        ];

        modules-right = [
          "group/tray-expander"
          "custom/separator"
          "network"
          "bluetooth"
          "pulseaudio"
          "memory"
          "cpu"
        ]
        ++ lib.optionals isLaptop [ "power-profiles-daemon" ]
        ++ [
          "battery"
          "custom/separator"
          "clock"
        ];

        # === Modules configuration ===

        "hyprland/workspaces" = {

          disable-scroll = true;
          all-outputs = false;
          format = "{name}";
          sort-by = "name";
          persistent-only = true;
          persistent-workspaces = {
            "*" = [
              1
              2
              3
              4
              5
              6
              7
              8
              9
            ];
          };

        };

        "custom/separator" = {
          format = "|";
          tooltip = false;
        };

        "cpu" = {
          interval = 10;
          format = "CPU {usage}%";
        };

        "memory" = {
          interval = 2;
          format = "MEM {used:0.1f}GB";
        };

        "clock" = {
          format = "{:%m/%d - %H:%M}";
          format-alt = "{:L%d %B W%V %Y}";
          tooltip-format = "<span>{calendar}</span>";
          calendar = {
            mode = "month";
            mode-mon-col = 3;
            on-click-right = "mode";
            format = {
              month = "<span color='#ffead3'><b>{}</b></span>";
              weekdays = "<span color='#ffc'>{}</span>";
              today = "<span color='#ff6699'><b><u>{}</u></b></span>";
            };
          };
        };

        "network" = {
          format-icons = [
            "󰤯"
            "󰤟"
            "󰤢"
            "󰤥"
            "󰤨"
          ];
          format = "{icon}";
          format-wifi = "{icon}";
          format-ethernet = "󰌗";
          format-disconnected = "󰤮";
          tooltip-format = "{ifname} {essid}\n{ipaddr}";
          on-click = "wifi-menu";
          on-click-right = "nmcli radio wifi toggle";
        };

        "bluetooth" = {
          format = "󰂯";
          format-on = "󰂯";
          format-off = "󰂲";
          format-disabled = "󰂲";
          format-connected = "󰂯";
          on-click = "bluetooth-menu";
          on-click-right = "bluetoothctl power toggle";
          tooltip = true;
          tooltip-format = "{status}";
          tooltip-format-connected = "{device_enumerate}";
          tooltip-format-enumerate-connected = "{device_alias}";
        };

        "pulseaudio" = {
          format = "{icon} {volume}%";
          format-muted = "";
          format-icons = {
            default = [
              ""
              ""
              ""
            ];
          };
          tooltip-format = "{desc}\nVolume: {volume}%";
          scroll-step = 5;
          # on-click, on-click-right, etc. can be added here if desired
        };

        "battery" = {
          format = "{capacity}% {icon}";
          format-icons = {
            default = [
              "󰁺"
              "󰁻"
              "󰁼"
              "󰁽"
              "󰁾"
              "󰁿"
              "󰂀"
              "󰂁"
              "󰂂"
              "󰁹"
            ];
            charging = [
              "󰂄"
              "󰂅"
              "󰂆"
              "󰂇"
              "󰂈"
              "󰂉"
              "󰢟"
            ];
          };
          states = {
            warning = 30;
            critical = 15;
          };
        };

        "power-profiles-daemon" = {
          format = "{icon}";
          tooltip-format = "Power profile: {profile}\nDriver: {driver}";
          format-icons = {
            default = "";
            performance = "";
            balanced = "";
            power-saver = "";
          };
        };

        "mpris" = {
          format = "{player_icon} {status_icon} {artist} - {title}";
          format-paused = "{player_icon} {status_icon} {artist} - {title}";
          max-length = 50;
          player-icons = {
            default = "";
            spotify = "";
            mpv = "";
          };
          status-icons = {
            paused = "⏸";
            playing = "▶";
          };
          on-click = "playerctl play-pause";
        };

        "group/tray-expander" = {
          orientation = "inherit";
          drawer = {
            transition-duration = 600;
            children-class = "tray-group-item";
          };
          modules = [
            "custom/expand-icon"
            "tray"
          ];
        };

        "custom/expand-icon" = {
          format = " ";
          tooltip = false;
        };

        "tray" = {
          icon-size = 16;
          spacing = 8;
          show-passive-items = true;
        };
      };
    };
  };
}
