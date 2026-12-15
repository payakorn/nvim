-- Extra treesitter jumps on top of LazyVim's ]f (function), ]c (class/struct), ]a (argument).
--   ]l / [l   next / previous loop start      (]L / [L  loop end)
--   ]o / [o   next / previous if-block start  (]O / [O  if-block end)
-- ]i / [i stay with Snacks (edges of the indent scope).
-- LazyVim turns these keys into buffer-local maps for every filetype whose parser has textobjects.
return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  opts = {
    move = {
      keys = {
        goto_next_start = { ["]l"] = "@loop.outer", ["]o"] = "@conditional.outer" },
        goto_next_end = { ["]L"] = "@loop.outer", ["]O"] = "@conditional.outer" },
        goto_previous_start = { ["[l"] = "@loop.outer", ["[o"] = "@conditional.outer" },
        goto_previous_end = { ["[L"] = "@loop.outer", ["[O"] = "@conditional.outer" },
      },
    },
  },
}
