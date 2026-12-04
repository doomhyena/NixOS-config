{ config, pkgs, ... }:

{
  users.users.doomhyena = {
    isNormalUser = true;
    description = "Csontos Anasztázia";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "docker"
      "scanner"
      "lp"
    ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  programs.zsh.enable = true;
}
