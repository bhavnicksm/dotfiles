# Host bootloader. bnixos used to ship exactly this; it now leaves
# `boot.loader.*` to the device layer.
{ ... }:

{
  boot.loader = {
    systemd-boot.enable = false;

    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      efiInstallAsRemovable = false;
      useOSProber = false;
      configurationLimit = 10;
    };

    timeout = 15;
    efi.canTouchEfiVariables = true;
  };
}
