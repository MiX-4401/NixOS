{
    description = "Multi-Host Modular System Configurations";
    
    inputs = {

        ###################
        # System software #
        ###################

        # NixOS nixpkgs contains: Software packages, helper libraries
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

        # Noctalia contains: Premade desktop environment
        noctalia.url = "github:noctalia-dev/noctalia";
        noctalia.inputs.nixpkgs.follows = "nixpkgs";

        noctalia-plugins = {
            url = "github:noctalia-dev/official-plugins";
            flake = false;
        };
    
        # Diskio contains: Helper libraries for declarative disk management
        disko.url = "github:nix-community/disko";
        disko.inputs.nixpkgs.follows = "nixpkgs";

        # Home manager contains: Software helper libraries for ~/.config and ~/ management
        home-manager.url = "github:nix-community/home-manager/release-26.05";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";

        # Stylix contains: Software helper libraries for system/application appearence management 
        stylix.url = "github:nix-community/stylix/release-26.05";
        stylix.inputs.nixpkgs.follows = "nixpkgs";

        # NixFlatpak contains: Software helper for declaritive Flatpak management (used for Bottles)
        # nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
        flatpaks.url = "github:in-a-dil-emma/declarative-flatpak/latest";

        #######################
        # Additional software #
        #######################

        # Browser Zen
        zen-browser.url = "github:youwen5/zen-browser-flake";
        zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    
        # Mediplayer PsySonic
        psysonic-mediaplayer = {
            type = "git";
            url = "https://github.com/Psysonic/psysonic";
            rev = "d42c426e69b669bd597f953b36869c41be93ba08";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs@{ self, nixpkgs, home-manager, disko, noctalia, flatpaks, ... }:
    let
        # Import my custom lib functions
        system = "x86_64-linux";
        pkgs = import nixpkgs { system = "x86_64-linux"; };
        myLib = import ./Lib/moduleBundle.nix { inherit inputs; };
    in { 
        
        # Devopment shells
        devShells.${system} = {
            forensics = import ./Modules/Shells/Forensics/default.nix { inherit pkgs; };                # nix develop .#forensics Forensics development shell
            troubleshooting = import ./Modules/Shells/Troubleshooting/default.nix { inherit pkgs; };    # nix develop .#troubleshooting Troubleshooting shell
        };

        # Hosts
        
        # My general use, gaming desktop
        nixosConfigurations.ejdesktop = myLib.mkHost {    # Uses my custom mkHost function to take care of boilerplate
            hostname = "ejdesktop";
            username = "ejradford";
            system = system;
            modules = [ ./Hosts/ejdesktop/V4/configuration.nix ];
            specialArgs = { };
        };

        # My general use, office laptop
        nixosConfigurations.ejlaptop = myLib.mkHost {    # Uses my custom mkHost function to take care of boilerplate
            hostname = "ejlaptop";
            username = "ejradford";
            system = system;
            # modules = [ ./Hosts/ejlaptop/V4/configuration.nix ];
            modules = [ ./Hosts/ejlaptop/V4/configuration.nix disko.nixosModules.disko];
            specialArgs = { };
        };

        # Anything else

        # ...

        #
    };
}
