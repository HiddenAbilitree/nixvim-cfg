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
      local osc52 = require('vim.ui.clipboard.osc52')
      vim.g.clipboard = {
        name = 'tern',
        copy = { ['+'] = { 'tern', 'copy' }, ['*'] = { 'tern', 'copy' } },
        paste = { ['+'] = osc52.paste('+'), ['*'] = osc52.paste('*') },
      }
    end
  '';
}
