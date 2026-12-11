vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.spell = true
vim.opt_local.spelllang = "en"
vim.opt_local.shiftwidth = 2
vim.opt_local.tabstop = 2

local map = function(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { buffer = true, desc = desc })
end

map("<leader>pp", "<cmd>TypstPreviewToggle<cr>", "Typst browser preview")
map("<leader>pz", function()
    vim.fn.jobstart({ "zathura", vim.fn.expand("%:p:r") .. ".pdf" }, { detach = true })
end, "Open PDF in zathura")
map("<leader>pm", "<cmd>LspTinymistPinMain<cr>", "Pin main file")
