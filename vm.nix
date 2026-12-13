# Personal VM overrides layered on top of `bnixos.nixosModules.vm` and
# `./personal.nix` for `nixosConfigurations.dotfiles-vm`.
{ lib, ... }:

{
  # Auto-login straight into Hyprland and set a dev password for sudo / SSH.
  users.users.bhavnick.initialPassword = "dev";

  services.displayManager.autoLogin = {
    enable = true;
    user = "bhavnick";
  };

  # Allow password SSH inside the isolated local VM (host port 2222 -> 22).
  services.openssh.settings.PasswordAuthentication = lib.mkForce true;

  # Skip sops-nix secret decryption in the VM so no age key is required, and
  # disable hardware cursors in Hyprland so the pointer renders over VNC.
  home-manager.users.bhavnick = {
    sops.secrets = lib.mkForce { };
    wayland.windowManager.hyprland.settings.config.cursor.no_hardware_cursors = true;
  };
}
