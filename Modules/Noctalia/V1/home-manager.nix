{ inputs, config, lib, pkgs, username, ... }: 

{

    # Import HomeManager libraries
    imports = [
        inputs.home-manager.nixosModules.home-manager
        ./Options/moduleBridge.nix
    ];

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.extraSpecialArgs = { 
        inherit inputs; 
        inherit username;
        wallpaper = config.core.system.misc.wallpaper.filename;   # Passthrough toplevel value of the wallpaper filename to home-manager's scope as a new variable
    };
       
    home-manager.users.${username} = {
        home.username = "${username}";
        home.homeDirectory = "/home/${username}";
        home.stateVersion = "26.05";
        imports = [
            ./Options/moduleBundle.nix
            {
                # Copy wallpaper pictures to ~/Pictures/Wallpapers
                home.file."/Pictures/Wallpapers/" = {
                    source = ./Wallpapers;
                    recursive = true;
                };
            }
        ];

        # Forced applications
        home.packages = with pkgs; [
            
            # Destop environment
            # wl-clipboard                    # Clipboard support
            font-awesome_5                  # Font support

            # User GUI applications
            nautilus                        # Filemanager (GTK)
            bitwarden-desktop               # PasswordManager      
            vscode                          # Coding IDE
            
            # User TUI applications
            yazi                            # Filemanager
            superfile                       # Filemanager
            btop                            # Resource monitor
            systemd-manager-tui             # SystemD service manager 

            # User CLI applications
            python3                         # Programming
            
            # External flake packages
            inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default  # Browser
        ];
    };
}
