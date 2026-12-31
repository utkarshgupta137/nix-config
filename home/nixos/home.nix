# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{
  inputs,
  ...
}:
{
  # You can import other home-manager modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/home-manager):
    # inputs.self.homeManagerModules.example

    # Or modules exported from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModules.default

    inputs.nix-index-database.homeModules.default

    # You can also split up your configuration and import pieces of it here:
    ../common.nix
    ../programs/alacritty.nix
    ../programs/zellij.nix
    ../services/dconf.nix
  ];

  home = {
    username = "utkarsh";
    homeDirectory = "/home/utkarsh";
  };

  # Make the trash folder searchable in GNOME
  xdg.desktopEntries.trash = {
    name = "Trash";
    comment = "Open the trash folder";
    exec = "nautilus --new-window trash:///";
    icon = "user-trash";
    categories = [ "Utility" ];
    settings.Keywords = "trash;wastebasket;rubbish;bin;deleted;";
  };
}
