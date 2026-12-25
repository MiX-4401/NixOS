{ inputs, config, lib, pkgs, ... }: 

{
    # Enable Hyprland Wayland compositor 
    programs.hyprland = { 
        enable = true; # GUI Desktop environment  
        withUWSM = true;       
        xwayland.enable = true;
    };

    # Enable Wayland Noctalia greeter build on Greetd
    services.displayManager.noctalia-greeter = {
        enable = true;
        settings.cursor.size = 24;
        settings.keyboard.layout = "us";
    };

    # Link Relevant xdg portal applications
    xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
            xdg-desktop-portal-hyprland
        ];
    }; 
}