{ inputs, wallpaper, ... }: 


{
    imports = [
        inputs.noctalia.homeModules.default
    ];
    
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
}