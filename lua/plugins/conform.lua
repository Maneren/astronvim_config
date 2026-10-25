--- Smart format on save
--- https://github.com/stevearc/conform.nvim
--- extends astrocommunity
--- adapted from https://code.mehalter.com/AstroNvim_user/~files/v5/lua/plugins/conform.lua

---@type LazySpec
return {
  "stevearc/conform.nvim",
  dependencies = { "mason-org/mason.nvim" },
  ---@param opts conform.setupOpts
  opts = function(_, opts)
    local buf_utils = require("astrocore.buffer")

    local function is_file_buffer(bufnr) return buf_utils.is_valid(bufnr) and buf_utils.has_filetype(bufnr) end

    opts.formatters_by_ft = {
      ["*"] = function(bufnr) return is_file_buffer(bufnr) and { "injected" } or {} end,
      fish = { "fish_indent" },
      go = { "gofmt" },
      haskell = { "ormolu" },
      just = { "just" },
      lua = { "stylua" },
      markdown = { "cbfmt", "prettierd" },
      python = { lsp_format = "prefer" },
      rust = { "rustfmt" },
      sh = { "beautysh" },
      sql = { "sqlfluff" },
      tex = { "tex-fmt" },
      toml = { "taplo" },
      cmake = { "gersemi" },
      ["_"] = function(bufnr)
        return is_file_buffer(bufnr) and { "trim_whitespace", "trim_newlines", "squeeze_blanks" } or {}
      end,
    }

    -- prettier filetypes
    vim.tbl_map(function(ft) opts.formatters_by_ft[ft] = { "prettierd" } end, {
      "javascript",
      "javascriptreact",
      "typescript",
      "typescriptreact",
      "vue",
      "css",
      "scss",
      "less",
      "html",
      "yaml",
      "yaml.ansible",
      "yaml.cfn",
      "graphql",
      "handlebars",
      "php",
      "twig",
    })
    vim.tbl_map(
      function(ft) opts.formatters_by_ft[ft] = { "fixjson", "prettierd", "prettier", stop_after_first = true } end,
      {
        "json",
        "jsonc",
        "json5",
      }
    )

    vim.tbl_map(function(ft) opts.formatters_by_ft[ft] = { "clang-format" } end, {
      "c",
      "cpp",
      "cuda",
      "objc",
      "objcpp",
    })
  end,
}
