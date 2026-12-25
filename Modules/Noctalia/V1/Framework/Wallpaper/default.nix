{ lib, config, ... }:

{
    # Copy wallpaper pictures to ~/Pictures/Wallpapers
    home.file."/Pictures/Wallpapers/" = {
        source = ./Pictures;
        recursive = true;
    };
}