vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local buf = args.buf
        local lsp = vim.lsp
        local k = function(mode, lhs, rhs) vim.keymap.set(mode, lhs, rhs, { buffer = buf }) end
        k('n', 'gn', lsp.buf.definition)
        k('n', 'gN', lsp.buf.declaration)
        k('n', 'gr', lsp.buf.references)
        k('n', 'gi', lsp.buf.implementation)
        k('n', 'K', lsp.buf.hover)
        k('n', '<leader>rn', lsp.buf.rename)
        k('n', '<leader>ca', lsp.buf.code_action)
        -- conform first, LSP as fallback
        k('n', '<leader>f', function()
            require('conform').format({ async = true, lsp_fallback = true })
        end)

        local client = lsp.get_client_by_id(args.data.client_id)
        if client and client:supports_method('textDocument/semanticTokens') then
            lsp.semantic_tokens.enable(true, { bufnr = buf })
        end
    end,
})

vim.lsp.config('*', {
    capabilities = require('blink.cmp').get_lsp_capabilities(),
})

-- Overrides
vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            runtime = { version = 'LuaJIT' },
            workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME },
            },
            diagnostics = { globals = { 'vim' } },
        },
    },
})

vim.lsp.config('emmet_language_server', {
    init_options = { showExpandedAbbreviation = 'always' },
})

-- html 
vim.lsp.config('html', {
    root_markers = { 'package.json', 'index.html', '.git' },
})

-- Enable
vim.lsp.enable({
    'rust_analyzer', 'lua_ls', 'gopls', 'zls', 'ts_ls', 'clangd',
    'pyright', 'cssls', 'html', 'svelte', 'jsonls', 'bashls',
    'dockerls', 'taplo', 'yamlls', 'tailwindcss',
    'r_language_server', 'jdtls', 'neocmake',
    'emmet_language_server', 'glsl_analyzer',
})

-- TODO: watch file error like this
--   Error  04:27:41 PM notify.error inotify: Couldn't watch new directory /home/nyxox/Projects/farm/worker/target/release/deps/rustco8oVwR/: No such file or directory
vim.lsp.config('rust_analyzer', {
    cmd = { 'nice', '-n', '19', 'rust-analyzer' }, -- lowest CPU priority, so your system stays responsive
    settings = {
        ['rust-analyzer'] = {
            numThreads = 4,
            cachePriming = { numThreads = 2 },
            checkOnSave = false,
            check = {
                command = 'check',       -- not 'clippy', which is much heavier
                allTargets = false,      -- skip tests/benches/examples
                extraArgs = { '--jobs', '2' },
            },
            cargo = {
                allTargets = false,
                extraEnv = { CARGO_BUILD_JOBS = '2' }, -- limits build scripts and dependency compiles
                -- buildScripts = { enable = false }, -- last resort, see below
            },
        },
    },
})

-- Typst
vim.lsp.config("tinymist", {
  cmd = { "tinymist" },
  filetypes = { "typst" },
  root_markers = { ".git" },
  settings = {
    formatterMode = "typstyle",
    exportPdf = "onType",
  },
})
vim.lsp.enable("tinymist")
