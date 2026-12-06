-- User mappings, including the ones carried over from the old Vim config (dotvim).
-- See guides/vim-migration.md for the full old -> new map.

local function git_push()
  vim.notify("git push...", vim.log.levels.INFO)
  vim.system({ "git", "push" }, { text = true }, function(result)
    vim.schedule(function()
      local output = vim.trim((result.stdout or "") .. "\n" .. (result.stderr or ""))
      local level = result.code == 0 and vim.log.levels.INFO or vim.log.levels.ERROR
      vim.notify(output ~= "" and output or "git push done", level, { title = "git push" })
    end)
  end)
end

local function git_diff_cached()
  local result = vim.system({ "git", "diff", "--cached" }, { text = true }):wait()
  if result.code ~= 0 then
    vim.notify(vim.trim(result.stderr or ""), vim.log.levels.ERROR, { title = "git diff --cached" })
    return
  end
  if vim.trim(result.stdout or "") == "" then
    vim.notify("Nothing staged", vim.log.levels.INFO, { title = "git diff --cached" })
    return
  end
  vim.cmd "new"
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(result.stdout, "\n", { trimempty = true }))
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].modifiable = false
  vim.bo[buf].filetype = "git"
  pcall(vim.api.nvim_buf_set_name, buf, "git diff --cached")
end

local function copy_git_url()
  require("snacks").gitbrowse {
    notify = false,
    open = function(url)
      vim.fn.setreg("+", url)
      vim.notify(url, vim.log.levels.INFO, { title = "URL copied" })
    end,
  }
end

local function picker(name)
  return function() require("snacks").picker[name]() end
end

return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      mappings = {
        n = {
          -- Buffers
          ["<Leader>bd"] = { "<esc>:bw<cr>", desc = "Closes current buffer" },
          ["<Leader>,"] = { "<esc>:e#<cr>", desc = "Goes to last opened buffer" },
          ["<Leader>l"] = { "<esc>:e#<cr>", desc = "Goes to last opened buffer" },

          -- Search
          ["<Leader>cs"] = { "<esc>:nohlsearch<cr>", desc = "Clear search highlight" },
          ["<Leader>/"] = { "<cmd>nohlsearch<cr>", desc = "Clear search highlight" },

          -- Formatting
          ["<Leader>jt"] = {
            '<esc>:%!ruby -rjson -e "print JSON.pretty_generate(JSON.parse(ARGF.read))"<esc>=%<cr>',
            desc = "Indent JSON file",
          },
          ["<Leader>xt"] = { "<esc>:%!xmllint --format -<cr>", desc = "Indent XML file" },

          -- Ruby
          ["<Leader>rdb"] = { "orequire 'pry'; binding.pry<esc>:w<cr>", desc = "Insert binding.pry below" },

          -- Comment (old tcomment shortcut)
          ["<Leader>c<Space>"] = { "gcc", remap = true, desc = "Toggle comment line" },

          -- File explorer
          ["<Leader>nt"] = { "<esc>:Neotree toggle reveal<cr>", desc = "Toggle file explorer" },
          ["<Leader>nf"] = { "<cmd>Neotree reveal<cr>", desc = "Reveal current file in explorer" },

          -- Git
          ["<Leader>tg"] = { function() require("gitsigns").toggle_signs() end, desc = "Toggle git signs" },
          ["<Leader>cu"] = { copy_git_url, desc = "Copy git URL of current file/line" },
          ["<Leader>sc"] = {
            function() require("gitsigns").blame_line { full = true } end,
            desc = "Show commit of current line",
          },
          ["<Leader>gP"] = { git_push, desc = "Git push" },
          ["<Leader>gD"] = { git_diff_cached, desc = "Git diff of staged changes" },

          -- Lists (old CocList shortcuts)
          ["<Space>a"] = { picker "diagnostics", desc = "Diagnostics" },
          ["<Space>e"] = { "<cmd>Mason<cr>", desc = "Mason (LSP/tools)" },
          ["<Space>c"] = { picker "commands", desc = "Commands" },
          ["<Space>o"] = { picker "lsp_symbols", desc = "Symbols of current file" },
          ["<Space>s"] = { picker "lsp_workspace_symbols", desc = "Workspace symbols" },
          ["<Space>j"] = { "<cmd>cnext<cr>", desc = "Next quickfix item" },
          ["<Space>k"] = { "<cmd>cprev<cr>", desc = "Previous quickfix item" },
          ["<Space>p"] = { picker "resume", desc = "Resume last picker" },
          ["<Space>y"] = { picker "registers", desc = "Registers" },
        },
        x = {
          ["<Leader>c<Space>"] = { "gc", remap = true, desc = "Toggle comment" },
        },
        t = {
          -- setting a mapping to false will disable it
          -- ["<esc>"] = false,
        },
      },
      commands = {
        Format = { function() vim.lsp.buf.format() end, desc = "Format current buffer with LSP" },
        OR = {
          function() vim.lsp.buf.code_action { context = { only = { "source.organizeImports" } }, apply = true } end,
          desc = "Organize imports",
        },
      },
    },
  },
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      mappings = {
        n = {
          ["<Leader>rn"] = {
            function() vim.lsp.buf.rename() end,
            desc = "Rename current symbol",
            cond = "textDocument/rename",
          },
          ["<Leader>ac"] = {
            function() vim.lsp.buf.code_action() end,
            desc = "LSP code action",
            cond = "textDocument/codeAction",
          },
        },
        x = {
          ["<Leader>a"] = {
            function() vim.lsp.buf.code_action() end,
            desc = "LSP code action (selection)",
            cond = "textDocument/codeAction",
          },
        },
      },
    },
  },
}
