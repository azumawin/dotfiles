-- basically checks the buffer filetype and uses formatters_by_ft table to decide which formatter to use when the require("conform").format() function is called.
-- note: the function formats in-buffer, not on-disk.
return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                lua = { "stylua" },
                nix = { "nixfmt" },
                python = { "black" },
                cs = { "csharpier" },
                tex = { "latexindent" },
                java = { "google-java-format" },
                xml = { "xmlformatter" },
                markdown = { "mdformat" },
                c = { "clang-format" },
                sql = { "pg_format" },
                toml = { "taplo" },
            },
            formatters = {
                stylua = {
                    prepend_args = {
                        "--column-width",
                        "100",
                        "--indent-type",
                        "Spaces",
                        "--indent-width",
                        "4",
                        "--quote-style",
                        "AutoPreferDouble",
                        "--call-parentheses",
                        "Always",
                    },
                },
                ["google-java-format"] = {
                    prepend_args = {
                        "--aosp",
                    },
                },
                mdformat = {
                    prepend_args = {
                        "--wrap",
                        "100",
                        "--number",
                    },
                },
                ["clang-format"] = {
                    prepend_args = {
                        "--style={BasedOnStyle: Google, IndentWidth: 4}",
                    },
                },

                -- change logs dir, dont format minted and codeblock environments, wrap lines longer than 100 chars.
                latexindent = {
                    prepend_args = {
                        "-m",
                        "-g",
                        "out/indent.log",
                        "-y",
                        "verbatimEnvironments:minted:1,verbatimEnvironments:codeblock:1,modifyLineBreaks:textWrapOptions:columns:100",
                    },
                },
            },
        },
        -- auto format buffer on save, will switch based on filetype detected
        config = function(_, opts)
            require("conform").setup(opts)
            local grp = vim.api.nvim_create_augroup("Formatting", { clear = true })
            vim.api.nvim_create_autocmd({ "BufWritePre", "BufReadPost" }, {
                group = grp,
                pattern = "*",
                callback = function(args)
                    require("conform").format({ bufnr = args.buf })
                end,
            })
        end,
    },
}
