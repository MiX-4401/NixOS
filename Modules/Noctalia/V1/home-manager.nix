{ inputs, config, lib, username, ... }: 

{

    # Import HomeManager libraries
    imports = [
        inputs.home-manager.nixosModules.home-manager                                           # Import Homemanager
        (lib.mkAliasOptionModule [ "desktop" ] [ "home-manager" "users" username "desktop" ])   # Create bridge between NixOS options and self defined modules under the HomeManager scope
    ];

    # Define global Homemanager default
    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.extraSpecialArgs = { inherit inputs; inherit username; wallpaper = config.core.system.misc.wallpaper.filename; };  # Passthrough toplevel value of the wallpaper filename to home-manager's scope as a new variable 
    
    # Define Homemanager users
    home-manager.users.${username} = {
        home.stateVersion = "26.11";
        home.username = "${username}";
        home.homeDirectory = "/home/${username}";
        
        imports = [
            ./Options/moduleBundle.nix
            ./Framework/moduleBundle.nix
        ];
    };
}
