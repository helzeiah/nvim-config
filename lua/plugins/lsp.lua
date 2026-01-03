return {
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
          library = {
            -- See the configuration section for more details
            -- Load luvit types when the `vim.uv` word is found
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
        },
      },

      { "j-hui/fidget.nvim", opts = {} },

      "saghen/blink.cmp",
    },
    config = function()
      local caps = require("blink.cmp").get_lsp_capabilities()

      vim.lsp.config("lua_ls", {
        capabilities = caps,
        settings = {
          Lua = {
            completion = { callSnippet = "Replace" },
          },
        },
      })
      vim.lsp.config("clangd", { capabilities = caps })
      vim.lsp.config("pyright", { capabilities = caps })
      vim.lsp.config("ts_ls", { capabilities = caps })
      vim.lsp.enable({ 'lua_ls', 'clangd', 'pyright', 'ts_ls' })
      vim.diagnostic.config({
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = "󰀪 ",
            [vim.diagnostic.severity.INFO] = "󰋽 ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
          },
        } or {},
        virtual_text = { source = "if_many", spacing = 2 },
      })
      local group = vim.api.nvim_create_augroup("my.lsp", { clear = true })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = group,
        callback = function(event)
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if not client then return end

          local map = function(keys, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end

          -- keymaps (kickstart)
          map("grn", vim.lsp.buf.rename, "[R]e[n]ame")
          map("gra", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
          local tb = require("telescope.builtin")
          map("grr", tb.lsp_references, "[G]oto [R]eferences")
          map("gri", tb.lsp_implementations, "[G]oto [I]mplementation")
          map("grd", tb.lsp_definitions, "[G]oto [D]efinition")
          map("grD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
          map("gO", tb.lsp_document_symbols, "Open Document Symbols")
          map("gW", tb.lsp_dynamic_workspace_symbols, "Open Workspace Symbols")
          map("grt", tb.lsp_type_definitions, "[G]oto [T]ype Definition")

          -- format on save (your behavior, but de-duped)
          if not client:supports_method("textDocument/willSaveWaitUntil", event.buf)
              and client:supports_method("textDocument/formatting", event.buf) then
            vim.api.nvim_create_autocmd("BufWritePre", {
              group = group,
              buffer = event.buf,
              callback = function()
                vim.lsp.buf.format({ bufnr = event.buf, id = client.id, timeout_ms = 1000 })
              end,
            })
          end

          -- document highlight (kickstart)
          if client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local hl = vim.api.nvim_create_augroup("my.lsp.highlight", { clear = false })

            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
              buffer = event.buf,
              group = hl,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
              buffer = event.buf,
              group = hl,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd("LspDetach", {
              group = vim.api.nvim_create_augroup("my.lsp.detach", { clear = true }),
              callback = function(ev2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds({ group = "my.lsp.highlight", buffer = ev2.buf })
              end,
            })
          end

          -- inlay hints toggle (kickstart)
          if client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
            map("<leader>th", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
            end, "[T]oggle Inlay [H]ints")
          end
        end,
      })
    end,
  },
}
