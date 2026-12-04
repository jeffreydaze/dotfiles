return {
  "smnatale/remark.nvim",
  -- No required plugin dependencies. Requires Neovim >= 0.12.
  -- Optional: GitHub CLI (`gh`) for :RemarkExport github.
  -- Optional companions: zdiff.nvim, codediff.nvim, diffview.nvim, gitsigns.nvim.
  cmd = {
    "RemarkComment",
    "RemarkComments",
    "RemarkEdit",
    "RemarkDelete",
    "RemarkDone",
    "RemarkView",
    "RemarkExport",
    "RemarkStart",
    "RemarkClear",
  },
  keys = {
    { "<leader>rc", "<cmd>RemarkComment<cr>", mode = { "n", "x" }, desc = "Remark: comment line/selection" },
    { "<leader>rf", "<cmd>RemarkComment!<cr>", mode = "n", desc = "Remark: comment whole file" },
    { "<leader>rd", "<cmd>RemarkDone<cr>", mode = "n", desc = "Remark: copy review to clipboard" },
  },
  opts = {},
}
