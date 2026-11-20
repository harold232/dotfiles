return {
  -- Treesitter syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    config = function()
      local langs = {
        "java", "sql", "typescript", "tsx", "javascript",
        "python", "php", "html", "css", "json", "yaml",
        "dockerfile", "lua", "markdown", "markdown_inline", "bash", "http",
      }

      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        configs.setup({
          ensure_installed = langs,
          highlight = { enable = true },
          indent = { enable = true },
        })
      else
        require("nvim-treesitter").setup({})
        require("nvim-treesitter").install(langs)
        vim.api.nvim_create_autocmd("FileType", {
          callback = function(args)
            pcall(vim.treesitter.start, args.buf)
          end,
        })
      end
    end,
  },

  -- LSP servers, formatters, and debuggers manager (Mason)
  {
    "williamboman/mason.nvim",
    opts = {},
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "jdtls",
        "java-debug-adapter",
        "java-test",
        "sqls",
        "sql-formatter",
        "ts_ls",
        "pyright",
        "ruff",
        "intelephense",
        "html",
        "cssls",
        "jsonls",
        "yamlls",
        "dockerls",
        "docker_compose_language_service",
        "lua_ls",
        "stylua",
        "marksman",
        "prettier",
      },
    },
  },

  -- Native LSP configuration and language servers
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      require("mason-lspconfig").setup({
        automatic_enable = {
          exclude = { "jdtls" },
        },
      })

      local servers = {
        "ts_ls", "pyright", "intelephense", "html", "cssls",
        "jsonls", "yamlls", "dockerls", "docker_compose_language_service",
        "lua_ls", "marksman", "sqls",
      }

      for _, server in ipairs(servers) do
        vim.lsp.config(server, { capabilities = capabilities })
        vim.lsp.enable(server)
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
          vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Go to references" }))
          vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
        end,
      })
    end,
  },

  -- Java / Spring Boot LSP (runtime in Java 25, projects in Java 8/17/21/25)
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    dependencies = { "saghen/blink.cmp" },
    config = function()
      local jdtls_bin = vim.fn.stdpath("data") .. "/mason/bin/jdtls"
      if vim.fn.executable(jdtls_bin) ~= 1 then
        return
      end

      local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- Java runtime to execute the jdtls daemon (Eclipse 1.63+ requires Java 25)
      local java_exec = "/usr/lib/jvm/java-25-openjdk-amd64/bin/java"
      if vim.fn.executable(java_exec) ~= 1 then
        java_exec = "/usr/lib/jvm/java-21-openjdk-amd64/bin/java"
      end

      local function attach_jdtls(bufnr)
        bufnr = bufnr or vim.api.nvim_get_current_buf()
        if vim.bo[bufnr].buftype ~= "" or vim.bo[bufnr].filetype ~= "java" then
          return
        end

        local bufname = vim.api.nvim_buf_get_name(bufnr)
        local root_dir = vim.fs.root(bufnr, { "pom.xml", "build.gradle", "mvnw", "gradlew", ".git" })
        if not root_dir and bufname ~= "" then
          root_dir = vim.fs.dirname(bufname)
        end
        if not root_dir or root_dir == "" then
          root_dir = vim.fn.getcwd()
        end

        local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
        local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name

        require("jdtls").start_or_attach({
          cmd = {
            jdtls_bin,
            "--java-executable=" .. java_exec,
            "-data",
            workspace_dir,
          },
          root_dir = root_dir,
          capabilities = capabilities,
          settings = {
            java = {
              configuration = {
                runtimes = {
                  {
                    name = "JavaSE-1.8",
                    path = "/usr/lib/jvm/java-8-openjdk-amd64",
                    default = true,
                  },
                  {
                    name = "JavaSE-17",
                    path = "/usr/lib/jvm/java-17-openjdk-amd64",
                  },
                  {
                    name = "JavaSE-21",
                    path = "/usr/lib/jvm/java-21-openjdk-amd64",
                  },
                  {
                    name = "JavaSE-25",
                    path = "/usr/lib/jvm/java-25-openjdk-amd64",
                  },
                },
              },
            },
          },
        })
      end

      if vim.bo.filetype == "java" then
        attach_jdtls(vim.api.nvim_get_current_buf())
      end

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function(args)
          attach_jdtls(args.buf)
        end,
      })
    end,
  },

  -- Format on save (Ctrl+S)
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        sql = { "sql_formatter" },
      },
      format_on_save = {
        timeout_ms = 1000,
        lsp_format = "fallback",
      },
    },
  },
}
