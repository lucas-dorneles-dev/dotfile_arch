return {
  "taigrr/cyberpunk.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = true,
    italic_comments = true,
    bold_keywords = true,
  },
  config = function(_, opts)
    require("cyberpunk").setup(opts)
    vim.cmd.colorscheme("cyberpunk")

    -- overrides manuais que já tínhamos
    vim.api.nvim_set_hl(0, "@variable", { fg = "#FF6AC1" })
    vim.api.nvim_set_hl(0, "@variable.parameter", { fg = "#FF6AC1" })
    vim.api.nvim_set_hl(0, "@function.call", { fg = "#66FCF1" })
    vim.api.nvim_set_hl(0, "@number", { fg = "#39FF14" })
    vim.api.nvim_set_hl(0, "@function", { fg = "#39FF14" })
    vim.api.nvim_set_hl(0, "@function.method.call", { fg = "#39FF14" })
    vim.api.nvim_set_hl(0, "@comment", { fg = "#9AA0A6", italic = true })
    vim.api.nvim_set_hl(0, "Comment", { fg = "#9AA0A6", italic = true })

    -- suaviza TODAS as cores pra ~75% da intensidade original,
    -- misturando com a cor de fundo
    local function hex_to_rgb(hex)
      return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
    end

    local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
    local bg_hex = normal.bg and string.format("%06x", normal.bg) or "000000"
    local br, bgc, bb = hex_to_rgb(bg_hex)
    local factor = 0.80

    local names = vim.fn.getcompletion("", "highlight")
    for _, name in ipairs(names) do
      local ok, def = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
      if ok and def.fg then
        local hex = string.format("%06x", def.fg)
        local r, g, b = hex_to_rgb(hex)
        local nr = math.floor(r * factor + br * (1 - factor))
        local ng = math.floor(g * factor + bgc * (1 - factor))
        local nb = math.floor(b * factor + bb * (1 - factor))
        def.fg = tonumber(string.format("%02x%02x%02x", nr, ng, nb), 16)
        vim.api.nvim_set_hl(0, name, def)
      end
    end
  end,
}
