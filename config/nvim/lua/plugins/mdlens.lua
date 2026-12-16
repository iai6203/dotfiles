return {
  -- LazyVim의 lang.markdown extra가 넣는 플러그인으로, <leader>cp가 겹친다.
  { "iamcco/markdown-preview.nvim", enabled = false },
  {
    "iai6203/mdlens",
    name = "mdlens.nvim",
    version = "*",
    build = "cd app && npm run setup",
    cmd = { "MdlensOpen", "MdlensClose", "MdlensToggle" },
    keys = {
      { "<leader>cp", "<cmd>MdlensToggle<cr>", ft = "markdown", desc = "Markdown Preview (mdlens)" },
    },
    opts = {
      theme = "dark",
      font = "JetBrainsMono Nerd Font",
      width = "wide",
    },
  },
}
