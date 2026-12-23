{ inputs, wallpaper, ... }: 

# Keybinds for https://docs.noctalia.dev/noctalia/v5.8.0/ipc/
# noctalia msg:
# annotate              Draw on the screen over running apps
# bar-hide              Hide the bar
# bar-show              show the bar
# color-pick            pick a colour on the screen
# media need more information
# mic-mute              mute the mic
# nightlight-disable    Disable nightlight
# nightligh-enable      enable nightlight
# screenshot-annotate   screenshot and annotate
# screenshot-fullscreen screenshot screen
# screenshot-region     screenshot region
# settings-open         open noctalia settings
# volume-up             increase volume
# volume-down           decrease volume
# volume-mute           mute volume
# wifi-enable           enable wifi
# wifi-disable          disable wifi  
# bluetooth-enable      enable bluetooth F10
# bluetooth-disable     disable bluetooth F10
# noctalia msg window-switcher hold - switch between windows alt tab style - forwards
# noctalia msg window-switcher hold reverse - switch between windows alt tab style - backwards
# session lock          lock computer
# session lock-and-suspend  suspend computer
# session logout        logout user
# sesion reboot-uefi    reboot to uefi
#

{

    options = {
        # desktop.packages.noctalia.examplesetting = lib.mkOption {
        #     type = lib.types.float;
        #     default = -1.0;
        #     description = "example";
        # };
    };

    config = {
        imports = [
            inputs.noctalia.homeModules.default
        ];

        # Import standalone configs
        home.file."/.config/noctalia/" = {
            source = ./Configs;
            recursive = true;
        };
        
        # Set Noctalia NixOS module configs 
        programs.noctalia = {
            enable = true;
            settings = {
                theme.mode = "dark";
                theme.source = "bultin";
                builtin = "Catppuccin";
                
                wallpaper = {
                    enable = true;
                    default.path = "./Wallpapers/${wallpaper}";
                };
            };
        };
    };
}