{ inputs, pkgs, ... }: {
  imports = [ inputs.lazyvim.homeManagerModules.default ];

  # NVIM LAZYVIM CONFIG

  programs.lazyvim = {
    enable = true;

    pluginSource = "latest";

    extras = {
      lang = {
        nix.enable = true;
      };
    };

    extraPackages = with pkgs; [
      statix
      nixd
      alejandra
    ];



    plugins = {
      colorscheme = ''
        local erika, c = pcall(dofile, vim.fn.expand("~/.cache/matugen/nvim-colors.lua"))
        local overrides = erika and { mocha = { blue = c.blue, text = c.text } } or {}
        local highlights = erika and { CursorLine = { bg = c.cursorline } } or {}


        return {
          {
            "catppuccin/nvim",
            name = "catppuccin",
            opts = {
              transparent_background = true,
              color_overrides = overrides,
              custom_highlights = highlights,
            },
          },
          {
            "LazyVim/LazyVim",
            opts = { colorscheme = "catppuccin-mocha" },
          },
        }
      '';
    };
  };
}
