require("lazy").setup({

  -- File tree
  { "preservim/nerdtree",
    cmd = "NERDTreeToggle",
    config = function()
      vim.cmd([[
        autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif
      ]])
    end,
  },

  -- Pywal colorscheme (loaded first, highest priority)
  { "dylanaraps/wal.vim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("colorscheme wal")
      -- cursorline: solid dark bg contrasts against 0.85 opacity kitty bg
      vim.cmd("highlight CursorLine cterm=NONE ctermbg=0 ctermfg=NONE")
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "*",
        callback = function()
          vim.cmd("highlight CursorLine cterm=NONE ctermbg=0 ctermfg=NONE")
        end,
      })
    end,
  },

  -- Status line
  { "vim-airline/vim-airline",
    dependencies = { "vim-airline/vim-airline-themes" },
    config = function()
      vim.g.airline_theme = "wal"
    end,
  },

  -- LaTeX
  { "lervag/vimtex",
    ft = { "tex", "latex" },
    config = function()
      vim.g.tex_flavor = "latex"
      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_quickfix_mode = 1
      vim.opt.conceallevel = 1
      vim.g.tex_conceal = "abdmg"
    end,
  },

  -- LaTeX concealment (nicer math symbols)
  { "KeitaNakamura/tex-conceal.vim",
    ft = { "tex", "latex" },
    config = function()
      vim.opt.conceallevel = 1
      vim.g.tex_conceal = "abdmg"
      vim.cmd("hi Conceal ctermbg=none")
    end,
  },

  -- LeetCode
  { "ianding1/leetcode.vim",
    cmd = { "LeetCodeList", "LeetCodeTest", "LeetCodeSubmit" },
    config = function()
      vim.g.leetcode_browser = "firefox"
      vim.g.leetcode_china = 1
    end,
  },

  -- Snippets
  { "SirVer/ultisnips",
    config = function()
      vim.g.UltiSnipsExpandTrigger = "<tab>"
      vim.g.UltiSnipsJumpForwardTrigger = "<tab>"
      vim.g.UltiSnipsJumpBackwardTrigger = "<s-tab>"
      vim.g.UltiSnipsEditSplit = "vertical"
    end,
  },

  -- Git
  { "tpope/vim-fugitive" },

  -- Pandoc / Rmarkdown
  { "vim-pandoc/vim-pandoc" },
  { "vim-pandoc/vim-pandoc-syntax" },
  { "vim-pandoc/vim-rmarkdown" },

  -- Julia
  { "JuliaEditorSupport/julia-vim" },

  -- Taskwarrior
  { "blindFS/vim-taskwarrior" },

  -- LAMMPS syntax
  { "https://github.com/tommason14/lammps.vim" },

  -- Image rendering (kitty graphics protocol)
  { "3rd/image.nvim",
    build = false,
    config = function()
      require("image").setup({
        backend = "kitty",
        integrations = {
          markdown = { enabled = true, download_remote_images = true },
          neorg = { enabled = false },
          typst = { enabled = false },
        },
        max_width = 100,
        max_height = 20,
        max_height_window_percentage = math.huge,
        max_width_window_percentage = math.huge,
        window_overlap_clear_enabled = true,
        window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
        editor_only_render_when_focused = false,
        tmux_show_only_in_active_window = true,
        hijack_file_patterns = { "*.png", "*.jpg", "*.gif", "*.webp", "*.svg" },
      })
    end,
  },

  -- Jupyter kernel integration with inline output
  { "benlubas/molten-nvim",
    version = "^1.0.0",
    lazy = false,
    build = ":UpdateRemotePlugins",
    init = function()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_auto_open_output = false
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = true
      vim.g.molten_virt_lines_off_by_1 = true
      -- set plotly to png so molten can render it via image.nvim
      vim.g.molten_kernel_init_script = "import plotly.io as pio; pio.renderers.default = 'png'"
    end,
    keys = {
      { "<leader>mi", ":MoltenInit<CR>",                   desc = "Init kernel" },
      { "<leader>e",  function() return vim.fn["MoltenEvaluateOperator"]() end,
                      expr = true, desc = "Evaluate operator" },
      { "<leader>el", ":MoltenEvaluateLine<CR>",           desc = "Evaluate line" },
      { "<leader>e",  ":<C-u>MoltenEvaluateVisual<CR>",   mode = "v", desc = "Evaluate visual" },
      { "<leader>rr", ":MoltenReevaluateCell<CR>",         desc = "Re-evaluate cell" },
      { "<leader>os", ":noautocmd MoltenEnterOutput<CR>",  desc = "Enter output" },
      { "<leader>oh", ":MoltenHideOutput<CR>",             desc = "Hide output" },
      { "<leader>md", ":MoltenDelete<CR>",                 desc = "Delete cell" },
    },
  },

  -- Markdown rendering
  { "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ft = { "markdown", "quarto", "rmarkdown" },
    config = function()
      -- quarto and rmarkdown use the markdown treesitter parser
      vim.treesitter.language.register("markdown", "quarto")
      vim.treesitter.language.register("markdown", "rmarkdown")
      require("render-markdown").setup({
        file_types = { "markdown", "quarto", "rmarkdown" },
      })
    end,
  },

  -- Treesitter (required by render-markdown)
  { "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      ensure_installed = { "markdown", "markdown_inline", "python", "lua", "r", "query" },
      highlight = { enable = true },
    },
    config = function(_, opts)
      pcall(function() require("nvim-treesitter.configs").setup(opts) end)
    end,
  },

  -- LSP completions and diagnostics inside embedded code blocks
  { "jmbuhr/otter.nvim",
    lazy = true,
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {},
  },

  -- Quarto document support (.qmd): cell-aware execution via molten
  { "quarto-dev/quarto-nvim",
    ft = { "quarto" },
    dependencies = { "jmbuhr/otter.nvim", "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("quarto").setup({
        lspFeatures = {
          languages = { "python", "r", "julia", "bash" },
          chunks = "all",
          diagnostics = { enabled = true, triggers = { "BufWritePost" } },
          completion = { enabled = true },
        },
        codeRunner = {
          enabled = true,
          default_method = "molten",
        },
      })
    end,
  },

  -- Icons (required by render-markdown)
  { "nvim-tree/nvim-web-devicons", lazy = true },

})
