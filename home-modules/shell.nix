{ pkgs, ... }: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
        if command -v nix-your-shell >/dev/null 2>&1; then
            nix-your-shell zsh | source /dev/stdin
        fi

        bindkey '^ ' autosuggest-accept
       
        bindkey '^[^M' autosuggest-execute

        bindkey '^[[1;5C' forward-word
        bindkey '^[[1;5D' backward-word

    '';
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  home.shellAliases = {
    l = "eza -blF --git --header --group-directories-first --icons=auto --color=auto";
    ll = "eza -la --git --header --octal-permissions --group-directories-first --icons=auto --color=auto";
    la = "eza -la --git --header --group-directories-first --icons=auto --color=auto";
    lm = "eza -l --git --header --sort=modified --reverse --group-directories-first --icons=auto --color=auto";

    l1 = "eza --oneline --group-directories-first --icons=auto --color=auto";
    lt = "eza --tree --level=2 --group-directories-first --icons=auto --color=auto";
    ls = "eza --group-directories-first --icons=auto --color=auto";

    nrs = "sudo nixos-rebuild switch --flake ~/dotfiles#laptop";
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

    programs.starship = {
     enable = true;
     enableZshIntegration = true;

      settings = {
       add_newline = false;
       format = "$directory$git_branch$git_status$nix_shell$character";

      character = {
        success_symbol = "[❯](bold #7aa2f7)";
        error_symbol = "[❯](bold #f7768e)";
      };

      directory = {
        style = "bold #7dcfff";
        truncation_length = 3;
        truncate_to_repo = true;
      };

      git_branch = {
        symbol = " ";
        style = "bold #bb9af7";
      };

      git_status = {
        style = "bold #e0af68";
      };

      nix_shell = {
        symbol = " ";
        impure_msg = "";
        style = "bold #7aa2f7";
        format = "via [$symbol$state]($style) ";
      };
    };
  };

}
