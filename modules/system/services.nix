{
  services = {
    displayManager.ly = {
      enable = true;
      settings = {
        save = true;
	      load = true;
	      session_log = ".local/state/ly-session.log";
      };
    };
    xserver = {
      enable = false;
      xkb.layout = "us";
    };
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
      wireplumber.enable = true;
    };
    fstrim.enable = true;
    dbus.enable = true;
    fwupd.enable = true;
    openssh.enable = true;
    udisks2.enable = true;
    gvfs.enable = true;
    power-profiles-daemon.enable = true;
    adw-bluetooth.enable = true;
    flatpak.enable = true;
    xserver.videoDrivers = [ "amdgpu" ];
  };

  #rtkit
  security.rtkit.enable = true;
}
