# Generates a package-category wrapper module for one platform, collapsing the
# previously parallel per-category x per-platform wrappers (#128). The category
# data lives in ./<category>.nix next to this helper.
#
#   platform = "home"   -> home.packages              (home-manager)
#   platform = "nixos"  -> environment.systemPackages (NixOS)
#   platform = "darwin" -> environment.systemPackages (pkg.common + pkg.darwinNix) + homebrew
#
# The home and nixos modules of the same category share an option name but write
# to different sinks; they never coexist on one host (a host is one platform), so
# the generated options do not collide.
#
# Usage (in a tree's default.nix):
#   imports = map (category: mkPackageModule { inherit category; platform = "home"; }) categories;
{
  category,
  platform,
}:

{
  lib,
  config,
  pkgs,
  ...
}:

let
  name = "${category}Packages";
  pkg = import (./. + "/${category}.nix");
  opt = config.${name};

  # A category gets a heavy/GUI toggle for each of those attrs its data declares,
  # and only on the linux platforms (home, nixos); darwin installs common (+ darwinNix)
  # with no toggles. Keyed off the data shape, not the name, so the helper holds no
  # category-specific knowledge.
  isLinux = platform == "home" || platform == "nixos";
  hasHeavy = pkg ? heavy && isLinux;
  hasGui = pkg ? linuxGui && isLinux;

  # Linux package selection. Referenced only by the home/nixos branches below;
  # must stay out of the darwin branch, since it touches linux-only data
  # (pkg.linux/linuxGui/heavy) and the linux-only toggle options.
  linuxSelection =
    (pkg.common pkgs)
    ++ (pkg.linux pkgs)
    ++ (lib.optionals pkgs.stdenv.isx86_64 (pkg.linuxX86 pkgs))
    ++ (lib.optionals (hasHeavy && opt.enableHeavy) (pkg.heavy pkgs))
    ++ (lib.optionals (hasGui && opt.enableGui) (pkg.linuxGui pkgs));
in
{
  options.${name} = {
    enable = lib.mkEnableOption "enables ${name}";
  }
  // lib.optionalAttrs hasGui {
    enableGui = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Include GUI/desktop packages (disable for headless/container environments)";
    };
  }
  // lib.optionalAttrs hasHeavy {
    enableHeavy = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Include this category's heavy packages (disable for lightweight/container environments)";
    };
  };

  config = lib.mkIf opt.enable (
    if platform == "home" then
      { home.packages = linuxSelection; }
    else if platform == "nixos" then
      { environment.systemPackages = linuxSelection; }
    else
      {
        environment.systemPackages =
          (pkg.common pkgs) ++ (lib.optionals (pkg ? darwinNix) (pkg.darwinNix pkgs));
        homebrew = {
          inherit (pkg.darwin) brews casks masApps;
        };
      }
  );
}
