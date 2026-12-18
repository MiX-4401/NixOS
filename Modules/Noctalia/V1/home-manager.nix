{ username, inputs, pkgs, pkgs-updated, wallpaper, ... }:

{
    imports = [ inputs.home-manager.nixosModules.home-manager ];
    home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        # extraSpecialArgs = { inherit inputs username wallpaper; };
       
        users.${username} = {
            home.username = "${username}";
            home.homeDirectory = "/home/${username}";
            home.stateVersion = "26.05";
            imports = [
                inputs.noctalia.homeModules.default
            ];

            programs.noctalia.enable = true;
            programs.noctalia.settings = {
                theme.mode = "dark";
                theme.source = "bultin";
                builtin = "Catppuccin";
                wallpaper.enable = true;
                wallpaper.default.path = "./Wallpapers/halo04.jpg";
            };

            wayland.windowManager.hyprland = {
                enable = true;
                configType = "lua";

                # Import hyprland configs
                extraConfig = ''
                    hl.on("hyprland.start", function()
                        hl.exec_cmd("noctalia")
                    end)
                '';
            };
        };
    };
}
