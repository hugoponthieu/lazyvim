return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      sections = {
        { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
        -- {
        --   icon = " ",
        --   title = "Git Status",
        --   section = "terminal",
        --   enabled = function()
        --     return Snacks.git.get_root() ~= nil
        --   end,
        --   cmd = "git status --short --branch --renames",
        --   height = 5,
        --   padding = 1,
        --   ttl = 5 * 60,
        --   indent = 3,
        -- },
        --     function()
        --       local in_git = Snacks.git.get_root() ~= nil
        --       if not in_git then
        --         return {}
        --       end
        --       local remote_url = vim.fn.system("git remote get-url origin 2>/dev/null"):gsub("%s+$", "")
        --       local is_github = remote_url:find("github") ~= nil
        --       local is_gitlab = remote_url:find("gitlab") ~= nil
        --       if not (is_github or is_gitlab) then
        --         return {}
        --       end
        --       local cmds
        --       if is_github then
        --         cmds = {
        --           {
        --             title = "Open Issues",
        --             cmd = "gh issue list -L 3",
        --             key = "i",
        --             action = function()
        --               vim.fn.jobstart("gh issue list --web", { detach = true })
        --             end,
        --             icon = " ",
        --             height = 7,
        --           },
        --           {
        --             icon = " ",
        --             title = "Open PRs",
        --             cmd = "gh pr list -L 3",
        --             key = "P",
        --             action = function()
        --               vim.fn.jobstart("gh pr list --web", { detach = true })
        --             end,
        --             height = 7,
        --           },
        --         }
        --       else
        --         cmds = {
        --           {
        --             title = "Open Issues",
        --             cmd = "glab issue list --per-page 3",
        --             key = "i",
        --             action = function()
        --               vim.fn.jobstart("glab issue list --web", { detach = true })
        --             end,
        --             icon = " ",
        --             height = 7,
        --           },
        --           {
        --             icon = " ",
        --             title = "Open MRs",
        --             cmd = "glab mr list --per-page 3",
        --             key = "P",
        --             action = function()
        --               vim.fn.jobstart("glab mr list --web", { detach = true })
        --             end,
        --             height = 7,
        --           },
        --         }
        --       end
        --       return vim.tbl_map(function(cmd)
        --         return vim.tbl_extend("force", {
        --           pane = 2,
        --           section = "terminal",
        --           enabled = in_git,
        --           padding = 1,
        --           ttl = 5 * 60,
        --           indent = 3,
        --         }, cmd)
        --       end, cmds)
        --     end,
      },
    },
    terminal = {
      win = {
        border = "rounded",
        position = "float",
        backdrop = 60,
        height = 0.9,
        width = 0.9,
        zindex = 50,
      },
    },
    styles = {
      terminal = {
        keys = {
          q = "hide",
          gf = function(self)
            local f = vim.fn.findfile(vim.fn.expand("<cfile>"), "**")
            if f == "" then
              Snacks.notify.warn("No file under cursor")
            else
              self:hide()
              vim.schedule(function()
                vim.cmd("e " .. f)
              end)
            end
          end,
        },
      },
    },
  },
}
