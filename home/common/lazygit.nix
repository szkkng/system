{ ... }:
{
  programs.lazygit = {
    enable = true;
    settings = {
      git.diffRenderers = [
        {
          name = "Unified";
          command = "delta --dark --paging=never";
        }
        {
          name = "Side by side";
          command = "delta --dark --paging=never --side-by-side";
        }
      ];
      gui = {
        nerdFontsVersion = "3";
      };
      keybinding = {
        universal = {
          scrollUpMain = "<up>";
          scrollDownMain = "<down>";
        };
      };
    };
  };

  home.shellAliases = {
    lg = "lazygit";
  };
}
