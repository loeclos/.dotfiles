{
  config,
  ...
}:
{
  imports = [
    ./hardware/desktop.nix
    ../modules/system
  ];
  networking.hostName = "desktop";
  hardware.graphics = {
    enable = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.beta;
  };

  boot.loader.grub.useOSProber = true;

  boot.loader.grub.extraEntries = ''
    menuentry "Omarchy" {
      insmod part_gpt
      insmod part_msdos
      insmod fat
      search --no-floppy --fs-uuid --set=root 070F-0FD6
      chainloader /EFI/limine/limine_x64.efi
    }
  '';
}
