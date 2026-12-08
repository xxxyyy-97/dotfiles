require("lsp.lua_ls")
-- require("lsp.rust-analyzer")
require("lsp.pyright")

vim.filetype.add({
  pattern = {
    ['compose%..*'] = 'yaml.docker-compose',
    ['docker%-compose%..*'] = 'yaml.docker-compose',
  },
})

vim.lsp.enable({
	"rust-analyzer",
	"lua_ls",
  "pyright",
  "yamlls",
  "docker_language_server",
})


vim.diagnostic.config({
  --virtual_text = true,
  virtual_lines = true,
 -- virtual_lines = {current_line = true}
})



