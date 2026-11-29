{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.framework13 = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      # FrameWork Specific
      frameworkConf
      frameworkHardware
      # Required
      nix-settings
      cosmic # desktop environment
      home-manager
      stateVersion
      bootLoader
      users
      shell
      rmtrash
      time-zone
      # scx
      keyd
      # Declare that this nixos system uses unfree software
      disks
      unfree
      # Chaotic Required for
      #inputs.chaotic.nixosModules.default
      # CachyOS
      # cachyos
      # Optional Settings
      font
      # Optional Programs
      browser
      anki
      fish
      direnv
      office
      gaming
      flatpak
      nix-dev
      freetube
      # Optional Services
      syncthing
      tailscale
      ollama
      wireguard
      fingerprint
      # ollama-cuda
    ];
  };
}
