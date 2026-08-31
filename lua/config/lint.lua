local lint = require("lint")

-- Seuls les linters déjà installés sur cette machine sont activés.
-- Le nom à gauche est le filetype Neovim (`:set filetype?`).
lint.linters_by_ft = {
  c = { "clangtidy" },
  cpp = { "clangtidy" },
  rust = { "clippy" },

  -- Exemples à décommenter après installation de l'exécutable :
  -- python = { "ruff" },
  -- javascript = { "eslint_d" },
  -- javascriptreact = { "eslint_d" },
  -- typescript = { "eslint_d" },
  -- typescriptreact = { "eslint_d" },
  -- sh = { "shellcheck" },
  -- markdown = { "markdownlint-cli2" },
}

local function run_lint()
  local bufnr = vim.api.nvim_get_current_buf()

  lint.try_lint(nil, {
    ignore_errors = true,
    wrap_linter = function(linter)
      local key = string.format("lint:%d:%s", bufnr, linter.name)
      require("fidget").notify("Analyse en cours…", vim.log.levels.INFO, {
        key = key,
        annote = linter.name,
      })

      local parser = linter.parser
      if type(parser) == "function" then
        parser = require("lint.parser").accumulate_chunks(parser)
      end

      local on_done = parser.on_done
      parser.on_done = function(publish, parsed_bufnr, cwd)
        on_done(function(diagnostics)
          publish(diagnostics)
          require("fidget").notify(
            string.format("Analyse terminée — %d diagnostic(s)", #diagnostics),
            vim.log.levels.INFO,
            { key = key, annote = linter.name }
          )
        end, parsed_bufnr, cwd)
      end
      linter.parser = parser
      return linter
    end,
  })
end

vim.api.nvim_create_autocmd("BufWritePost", {
  group = vim.api.nvim_create_augroup("user_lint", { clear = true }),
  callback = run_lint,
})

vim.keymap.set("n", "<leader>cl", run_lint, { desc = "Relancer le lint" })
