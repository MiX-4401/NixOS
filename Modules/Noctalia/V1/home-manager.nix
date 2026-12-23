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
    };
}
