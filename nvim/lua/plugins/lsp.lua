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

  -- Full Lua development support with auto-completion for Neovim runtime APIs
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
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
        "typescript-language-server",
        "pyright",
        "ruff",
        "intelephense",
        "html-lsp",
        "css-lsp",
        "json-lsp",
        "yaml-language-server",
        "dockerfile-language-server",
        "docker-compose-language-service",
        "lua-language-server",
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
          vim.keymap.set("n", "gr", function() Snacks.picker.lsp_references() end, vim.tbl_extend("force", opts, { desc = "Go to references (usages)" }))
          vim.keymap.set("n", "gi", function() Snacks.picker.lsp_implementations() end, vim.tbl_extend("force", opts, { desc = "Go to implementations" }))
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

      -- Cross-platform Java runtime detection (Linux & macOS)
      local is_mac = vim.fn.has("mac") == 1 or vim.fn.has("macunix") == 1
      local java_exec = "java"
      local java_runtimes = {}

      if is_mac then
        local function mac_java_home(ver)
          local handle = io.popen("/usr/libexec/java_home -v " .. ver .. " 2>/dev/null")
          if handle then
            local path = handle:read("*a"):gsub("%s+", "")
            handle:close()
            if path ~= "" and vim.fn.isdirectory(path) == 1 then
              return path
            end
          end
          return nil
        end

        local mac_daemon = mac_java_home("25") or mac_java_home("21")
        if mac_daemon then
          java_exec = mac_daemon .. "/bin/java"
        end

        for _, item in ipairs({
          { name = "JavaSE-1.8", ver = "1.8", default = true },
          { name = "JavaSE-17", ver = "17" },
          { name = "JavaSE-21", ver = "21" },
          { name = "JavaSE-25", ver = "25" },
        }) do
          local p = mac_java_home(item.ver)
          if p then
            table.insert(java_runtimes, { name = item.name, path = p, default = item.default })
          end
        end
      else
        if vim.fn.executable("/usr/lib/jvm/java-25-openjdk-amd64/bin/java") == 1 then
          java_exec = "/usr/lib/jvm/java-25-openjdk-amd64/bin/java"
        elseif vim.fn.executable("/usr/lib/jvm/java-21-openjdk-amd64/bin/java") == 1 then
          java_exec = "/usr/lib/jvm/java-21-openjdk-amd64/bin/java"
        end

        for _, item in ipairs({
          { name = "JavaSE-1.8", path = "/usr/lib/jvm/java-8-openjdk-amd64", default = true },
          { name = "JavaSE-17", path = "/usr/lib/jvm/java-17-openjdk-amd64" },
          { name = "JavaSE-21", path = "/usr/lib/jvm/java-21-openjdk-amd64" },
          { name = "JavaSE-25", path = "/usr/lib/jvm/java-25-openjdk-amd64" },
        }) do
          if vim.fn.isdirectory(item.path) == 1 then
            table.insert(java_runtimes, item)
          end
        end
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
                runtimes = java_runtimes,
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

  -- Manual code formatting on demand (<leader>cf or <leader>F; disabled on save to avoid Git diffs against IntelliJ)
  {
    "stevearc/conform.nvim",
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Format file or selection",
      },
      {
        "<leader>F",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Format file or selection",
      },
    },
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
    },
  },

  -- IntelliJ-style usages & implementations at the right side of symbols
  {
    "Wansmer/symbol-usage.nvim",
    event = "LspAttach",
    opts = function()
      local SymbolKind = vim.lsp.protocol.SymbolKind
      return {
        vt_position = "end_of_line",
        kinds = {
          SymbolKind.Function,
          SymbolKind.Method,
          SymbolKind.Class,
          SymbolKind.Interface,
          SymbolKind.Constructor,
          SymbolKind.Field,
          SymbolKind.Property,
          SymbolKind.Variable,
          SymbolKind.Constant,
        },
        text_format = function(symbol)
          local res = {}

          if symbol.references then
            local usage = symbol.references == 1 and "usage" or "usages"
            local num = symbol.references == 0 and "no" or symbol.references
            table.insert(res, { ("   %s %s"):format(num, usage), "Comment" })
          end

          if symbol.implementation then
            local impl = symbol.implementation == 1 and "impl" or "impls"
            table.insert(res, { (" | %s %s"):format(symbol.implementation, impl), "Comment" })
          end

          return res
        end,
      }
    end,
  },
}
