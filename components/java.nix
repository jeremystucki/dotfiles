{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.java = {
    enable = true;
    package = pkgs.openjdk21;
  };

  # Lets /usr/bin/java (and so Xcode) find the JDK
  home.file = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    "Library/Java/JavaVirtualMachines/zulu-21.jdk".source =
      "${config.programs.java.package}/Library/Java/JavaVirtualMachines/zulu-21.jdk";
  };
}
