# hm/modules/default.nix
# barrel file for hm modules
{ lib, ... }:
{
  imports = [
    ./niri.nix
  ];
}
