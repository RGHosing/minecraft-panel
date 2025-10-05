{ pkgs, ... }: {
  # Which nixpkgs channel to use
  channel = "stable-24.05"; # or "unstable"

  # Packages to be installed in the development environment
  packages = with pkgs; [
    unzip
    openssh
    git
    qemu_kvm
    sudo
    cdrkit
    cloud-utils
    qemu
  ];

  # Environment variables for the workspace
  env = {
    EDITOR = "nano";
  };

  idx = {
    # Extensions from https://open-vsx.org (use "publisher.id")
    extensions = [
      "Dart-Code.flutter"
      "Dart-Code.dart-code"
    ];

    workspace = {
      onCreate = { };

      onStart = {
        # Keep alive, auto restart every 30 min, and auto-start panel + wings
        startup = ''
          # --- Keep-alive loop (prevents idle) ---
          nohup bash -c 'while true; do echo "Workspace is alive"; sleep 60; done' >/dev/null 2>&1 &

          # --- Auto restart every 30 minutes (1800 sec) ---
          nohup bash -c 'while true; do sleep 1800; echo "Restarting workspace..."; sudo reboot; done' >/dev/null 2>&1 &

          # --- Start Docker (needed for Wings) ---
          sudo service docker start

          # --- Start Pterodactyl Panel ---
          cd /workspace/panel && php artisan serve --host=0.0.0.0 --port=8080 &

          # --- Start Pterodactyl Wings Daemon ---
          cd /workspace/wings && sudo ./wings &
        '';
      };
    };

    # Disable previews completely
    previews = {
      enable = false;
    };
  };
}
