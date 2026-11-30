-- Xcode-flavoured syntax colours layered on top of the aether base palette.
local syntax = {
  ["@attribute"] = "#BF8555",
  ["@boolean"] = "#FC5FA3",
  ["@comment"] = "#7F8C98",
  ["@comment.documentation"] = "#7F8C98",
  ["@constant"] = "#D0BF69",
  ["@constant.builtin"] = "#FC5FA3",
  ["@constructor"] = "#5DD8FF",
  ["@function"] = "#67B7A4",
  ["@function.call"] = "#67B7A4",
  ["@function.method"] = "#67B7A4",
  ["@function.method.call"] = "#67B7A4",
  ["@function.builtin"] = "#A167E6",
  ["@keyword"] = "#FC5FA3",
  ["@keyword.conditional"] = "#FC5FA3",
  ["@keyword.exception"] = "#FC5FA3",
  ["@keyword.function"] = "#FC5FA3",
  ["@keyword.import"] = "#FD8F3F",
  ["@keyword.operator"] = "#FC5FA3",
  ["@keyword.repeat"] = "#FC5FA3",
  ["@keyword.return"] = "#FC5FA3",
  ["@number"] = "#D0BF69",
  ["@number.float"] = "#D0BF69",
  ["@operator"] = "#E5E5E7",
  ["@property"] = "#9EF1DD",
  ["@string"] = "#FC6A5D",
  ["@string.escape"] = "#D0BF69",
  ["@string.regexp"] = "#FC6A5D",
  ["@string.special"] = "#FC6A5D",
  ["@tag"] = "#5DD8FF",
  ["@tag.attribute"] = "#BF8555",
  ["@type"] = "#5DD8FF",
  ["@type.builtin"] = "#D0A8FF",
  ["@variable.builtin"] = "#FC5FA3",
  ["@variable.member"] = "#9EF1DD",
  ["@variable.parameter"] = "#E5E5E7",
  ["@module"] = "#A167E6",
  Comment = "#7F8C98",
  Constant = "#D0BF69",
  Function = "#67B7A4",
  Keyword = "#FC5FA3",
  Number = "#D0BF69",
  Statement = "#FC5FA3",
  String = "#FC6A5D",
  Type = "#5DD8FF",
  Structure = "#5DD8FF",
}

local function apply_syntax()
  for group, color in pairs(syntax) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.fg = tonumber(color:sub(2), 16)
    vim.api.nvim_set_hl(0, group, hl)
  end
end

return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = "#1E1E1E", dark_bg = "#181818", darker_bg = "#121212", lighter_bg = "#2C2C2E",
        fg = "#E5E5E7", dark_fg = "#636366", light_fg = "#C7C7CC", bright_fg = "#FFFFFF",
        muted = "#8E8E93",
        red = "#FF453A", yellow = "#FFD60A", orange = "#FF9F0A", green = "#32D74B",
        cyan = "#64D2FF", blue = "#0A84FF", magenta = "#BF5AF2", brown = "#AC8E68",
        bright_red = "#FF6961", bright_yellow = "#FFE45E", bright_green = "#5DE27A",
        bright_cyan = "#8FE0FF", bright_blue = "#409CFF", bright_magenta = "#DA8FFF",
        accent = "#EFB080", cursor = "#FFFFFF",
        foreground = "#E5E5E7", background = "#1E1E1E",
        selection = "#4A3A2E", selection_foreground = "#FFFFFF", selection_background = "#4A3A2E",
      },
    },
    init = function()
      vim.api.nvim_create_autocmd("ColorScheme", { pattern = "aether", callback = apply_syntax })
      if vim.g.colors_name == "aether" then apply_syntax() end
    end,
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "aether" } },
}
