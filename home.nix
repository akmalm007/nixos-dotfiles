{ config, pkgs, ... }:

{
    home.username = "akmal";
    home.homeDirectory = "/home/akmal";
    programs.git.enable = true;
    home.stateVersion = "26.05";
    programs.zsh = {
        shellAliases = {
            btw = "echo i use nixos,btw";
        };
    };
    programs.git = {
        settings.user = {
            name = "Akmal Maulana";
            email = "akmalmaulana915@gmail.com";
        };
    };

}


