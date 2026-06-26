vim.g.mapleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    { "ellisonleao/gruvbox.nvim",           priority = 1000, config = true },
    { "nvim-treesitter/nvim-treesitter",    build = ":TSUpdate" },
    { "nvim-telescope/telescope.nvim",      dependencies = { "nvim-lua/plenary.nvim" } },
    { "williamboman/mason.nvim",            build = ":MasonUpdate" },
    { "williamboman/mason-lspconfig.nvim" },
    { "neovim/nvim-lspconfig" },
    { "hrsh7th/nvim-cmp",                   dependencies = {
        "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer", "hrsh7th/cmp-path", "L3MON4D3/LuaSnip",
    } },
    { "nvim-lualine/lualine.nvim",          dependencies = { "nvim-tree/nvim-web-devicons" } },
    { "nvim-tree/nvim-tree.lua",            dependencies = { "nvim-tree/nvim-web-devicons" } },
    { "lukas-reineke/indent-blankline.nvim" },
    { "nvim-orgmode/orgmode" },
    { "folke/which-key.nvim",           opts = {} },
}, {})

vim.opt.termguicolors = true
vim.cmd.colorscheme("gruvbox")
vim.opt.background = "dark"

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.splitright = true
vim.opt.splitbelow = true

local map = vim.keymap.set
map("n", "<Leader>ff", require("telescope.builtin").find_files, { desc = "Find files" })
map("n", "<Leader>fg", require("telescope.builtin").live_grep, { desc = "Live grep" })
map("n", "<Leader>fb", require("telescope.builtin").buffers, { desc = "Buffers" })
map("n", "<Leader>fh", require("telescope.builtin").help_tags, { desc = "Help tags" })
map("n", "<Leader>e", vim.diagnostic.open_float, { desc = "Diagnostic float" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<Leader>pv", "<cmd>NvimTreeToggle<CR>", { desc = "File explorer" })

local on_attach = function(_, bufnr)
    local bmap = function(mode, lhs, rhs, opts)
        vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { buffer = bufnr }, opts or {}))
    end
    bmap("n", "K", vim.lsp.buf.hover)
    bmap("n", "gd", vim.lsp.buf.definition)
    bmap("n", "gD", vim.lsp.buf.declaration)
    bmap("n", "gi", vim.lsp.buf.implementation)
    bmap("n", "gr", vim.lsp.buf.references)
    bmap("n", "<Leader>rn", vim.lsp.buf.rename)
    bmap("n", "<Leader>ca", vim.lsp.buf.code_action)
    bmap("n", "<Leader>f", function() vim.lsp.buf.format({ async = true }) end)
end

local capabilities = require("cmp_nvim_lsp").default_capabilities()
require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = {},
    handlers = {
        function(server_name)
            require("lspconfig")[server_name].setup({
                on_attach = on_attach,
                capabilities = capabilities,
            })
        end,
    },
})

local cmp = require("cmp")
cmp.setup({
    snippet = { expand = function(args) require("luasnip").lsp_expand(args.body) end },
    mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
    }),
    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "buffer" },
        { name = "path" },
    }),
})

require("nvim-treesitter.config").setup({
    ensure_installed = { "lua", "python", "rust", "go", "c", "cpp", "javascript", "typescript", "bash", "markdown", "org" },
    auto_install = true,
    highlight = { enable = true },
    indent = { enable = true },
})

require("lualine").setup({
    options = {
        theme = "gruvbox",
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
    },
    sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { "filename" },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
    },
})

require("nvim-tree").setup({
    sort = { sorter = "case_sensitive" },
    view = { width = 30 },
    renderer = {
        group_empty = true,
        icons = { show = { file = true, folder = true, git = true } },
    },
    filters = { dotfiles = false },
})

require("ibl").setup({
    indent = { char = "│" },
    scope = { enabled = true, show_start = false, show_end = false },
})

require("orgmode").setup({
    org_agenda_files = { "~/org/**/*" },
    org_default_notes_file = "~/org/notes.org",
    mappings = {
        global = {
            org_agenda = { "<Leader>oa" },
            org_capture = { "<Leader>oc" },
        },
        agenda = {
            org_agenda_todo = { "t" },
            org_agenda_done = { "d" },
            org_agenda_schedule = { "s" },
            org_agenda_deadline = { "-" },
        },
        capture = {
            org_capture_finalize = { "<C-c>" },
            org_capture_refile = { "<C-r>" },
            org_capture_kill = { "<C-k>" },
        },
        org = {
            org_todo = { "t" },
            org_toggle_checkbox = { "<C-Space>" },
            org_do_promote = { "<<" },
            org_do_demote = { ">>" },
            org_meta_return = { "<C-Return>" },
            org_open_at_point = { "<CR>" },
            org_follow_heading = { "<Tab>" },
            org_refile = { "<Leader>or" },
            org_insert_link = { "<Leader>il" },
            org_insert_timestamp = { "<Leader>it" },
            org_deadline = { "<Leader>id" },
            org_schedule = { "<Leader>is" },
            org_time_stamp_inactive = { "<Leader>i!" },
            org_export = { "<Leader>oe" },
        },
    },
})

map("n", "<Leader>ot", "<cmd> OrgTodo<CR>", { desc = "Org TODO" })
map("n", "<Leader>od", "<cmd> OrgDeadline<CR>", { desc = "Org deadline" })
map("n", "<Leader>os", "<cmd> OrgSchedule<CR>", { desc = "Org schedule" })
map("n", "<Leader>oi", "<cmd> OrgClockIn<CR>", { desc = "Org clock in" })
map("n", "<Leader>oo", "<cmd> OrgClockOut<CR>", { desc = "Org clock out" })
map("n", "<Leader>oa", "<cmd> OrgAgenda<CR>", { desc = "Org agenda" })
map("n", "<Leader>oc", "<cmd> OrgCapture<CR>", { desc = "Org capture" })
