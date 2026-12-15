return {
  "neovim/nvim-lspconfig",
  init = function()
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == "arduino_language_server" then
          client.server_capabilities.documentSymbolProvider = false
        end
      end,
    })
  end,
  opts = {
    servers = {
      arduino_language_server = {
        cmd = {
          "arduino-language-server",
          "-cli", "arduino-cli",
          "-cli-config", vim.fn.expand("~/.arduino15/arduino-cli.yaml"),
          "-clangd", "clangd",
          "-fqbn", "arduino:avr:uno", -- your board
        },
        capabilities = {
          textDocument = {
            completion = {
              completionItem = {
                insertReplaceSupport = false,
              },
            },
          },
        },
      },
    },
  },
}
