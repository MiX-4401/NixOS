{ inputs, wallpaper, ... }: 

# options = {
#         # desktop.packages.noctalia.examplesetting = lib.mkOption {
#         #     type = lib.types.float;
#         #     default = -1.0;
#         #     description = "example";
#         # };
#     };

{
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
        };
    };
}

