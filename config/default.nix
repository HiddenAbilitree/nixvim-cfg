{pkgs, ...}: {
  imports = [
    ./plugins
    ./keymaps
    ./opts
    ./theme.nix
  ];
  enableMan = true;
  viAlias = true;
  vimAlias = true;
  globals.mapleader = " ";
  clipboard.providers.wl-copy.enable = pkgs.stdenv.hostPlatform.isLinux;
  extraConfigLua = ''
    if vim.env.TERN_IDENTITY then
      vim.g.clipboard = 'osc52'
    end
  '';
}
