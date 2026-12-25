{ lib, config, pkgs, inputs, ... }:

{
    # Default applications installed without any exceptions
    home.packages = with pkgs; [
        
        # Destop environment
        font-awesome_5                  # Font support

        # User GUI applications
        nautilus                        # Filemanager (GTK)
        bitwarden-desktop               # PasswordManager      
        vscode                          # Coding IDE
        
        # User TUI applications
        yazi                            # Filemanager
        superfile                       # Filemanager
        btop                            # Resource monitor
        systemd-manager-tui             # Systemd service manager 

        # User CLI applications
        python3                         # Programming
        
        # External flake packages
        inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default  # Browser
    ];
}