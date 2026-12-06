{ pkgs, ... }:

{
  home.username = "nixos";
  home.homeDirectory = "/home/nixos";
  home.stateVersion = "26.11";

  programs.zsh.enable = true;

  programs.starship = {
    enable = true;
    presets = ["catppuccin-powerline"];
  };

  programs.neovim.enable = true;

  programs.fzf.enable = true;

  programs.delta.enable = true;

  programs.gpg.enable = true;

  programs.git = {
    enable = true;

    settings = {
      alias = {
        a     = "add -A";
        s     = "status";
        ci    = "commit";
        cia   = "commit --amend";
        cim   = "commit -m";
        cif   = "!git log -n 50 --pretty=format:'%h %s' --no-merges | fzf | cut -c -7 | xargs -o git commit --fixup";
        co    = "checkout";
        com   = "checkout main";
        cob   = "checkout -b";
        l     = "log --oneline --graph";
        pr    = "pull -pr";
        ri    = "rebase -i";
        rst   = "restore -- .";
      };

      branch = {
        sort = "-committerdate";
      };

      column.ul = "auto";

      commit.gpgsign = true;

      core.pager = "delta -s";

      fetch = {
        prune = true;
        pruneTags = true;
        all = true;
      };

      init.defaultBranch = "main";

      gpg.format = "ssh";

      push = {
        autoSetupRemote = true;
        default = "simple";
        followTags = true;
      };

      rebase = {
        autosquash = true;
        autostash = true;
      };

      rerere.enabled = true;

      tag.sort = "version:refname";
    };
    
    includes = [
      {
        path = "~/.config/git/config.inc";
      }
    ];
  };
}
