{ config, ... }:
{
  xdg.configFile."karabiner/karabiner.json".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/system/home/darwin/karabiner/karabiner.json";
}
