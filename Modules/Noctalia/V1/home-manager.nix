{ username, inputs, pkgs, pkgs-updated, wallpaper, ... }:

{
    imports = [ inputs.home-manager.nixosModules.home-manager ];
    home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        # extraSpecialArgs = { inherit inputs username wallpaper; };
        users.${username} = {
            imports = [
                inputs.noctalia.homeModules.defaults
            ];

            programs.noctalia.enable = true;
            programs.noctalia.settings = {
                theme.mode = "dark";
                theme.source = "bultin";
                builtin = "Catppuccin";
            };
            programs.noctalia.wallpaper = {
                enable = true;
                default.path = "./Wallpapers/halo04.jpg";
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
