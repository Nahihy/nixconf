{ nvf , lib , pkgs , ... }: {


  vim = {


    luaConfigRC.alpha-custom = lib.mkForce (lib.nvim.dag.entryAfter ["pluginConfigs"] ''
     local alpha = require("alpha")
     local dashboard = require("alpha.themes.dashboard")
  
     dashboard.section.header.val = vim.split([[
   
           ██╗ █████╗ ██╗   ██╗ █████╗ ██╗   ██╗██╗███╗   ███╗
           ██║██╔══██╗██║   ██║██╔══██╗██║   ██║██║████╗ ████║
           ██║███████║██║   ██║███████║██║   ██║██║██╔████╔██║
      ██   ██║██╔══██║╚██╗ ██╔╝██╔══██║╚██╗ ██╔╝██║██║╚██╔╝██║
      ╚█████╔╝██║  ██║ ╚████╔╝ ██║  ██║ ╚████╔╝ ██║██║ ╚═╝ ██║
       ╚════╝ ╚═╝  ╚═╝  ╚═══╝  ╚═╝  ╚═╝  ╚═══╝  ╚═╝╚═╝     ╚═╝
                                                            
                                                                  
     ]], "\n")
 
     alpha.setup(dashboard.opts)
    '');




    languages.java = {
      enable = true;
      treesitter.enable = true;
    };


    debugger.nvim-dap = {
      enable = true;
      ui.enable = true;
    };



    luaConfigRC.dapui-close-fix = lib.nvim.dag.entryAfter ["pluginConfigs"] ''
      local dap, dapui = require("dap"), require("dapui")
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
        vim.cmd("NvimTreeClose")
        vim.cmd("NvimTreeOpen")
       end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
        vim.cmd("NvimTreeClose")
        vim.cmd("NvimTreeOpen")
      end
    '';

    languages.enableDAP = true;

    extraPlugins = {
      nvim-dap-virtual-text = {
        package = pkgs.vimPlugins.nvim-dap-virtual-text;
        after = ["nvim-dap"];
        setup = "require('nvim-dap-virtual-text').setup()";
      };
    };

    extraPlugins.nvim-jdtls = {
      package = pkgs.vimPlugins.nvim-jdtls;
      after = ["nvim-dap"];
    };

    luaConfigRC.jdtls-setup = lib.nvim.dag.entryAfter ["pluginConfigs"] ''
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function()
          local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t')
          local workspace_dir = vim.fn.stdpath('data') .. '/jdtls-workspace/' .. project_name

          local config = {
            cmd = { "${pkgs.jdt-language-server}/bin/jdtls", "-data", workspace_dir },

            root_dir = vim.fs.root(0, { "gradlew", "mvnw", ".git", "pom.xml", "build.gradle" }),

            settings = {
              java = {
                format = { enabled = true },
                saveActions = { organizeImports = true },
                inlayHints = { parameterNames = { enabled = "all" } },
                signatureHelp = { enabled = true },
                completion = { favoriteStaticMembers = {} },
                configuration = {
                  runtimes = {
                    { name = "JavaSE-21", path = "${pkgs.jdk21}" },
                  },
                },
              },
            },

            init_options = {
              bundles = {
                -- java-debug jar for DAP support
                vim.fn.glob("${pkgs.vscode-extensions.vscjava.vscode-java-debug}/share/vscode/extensions/vscjava.vscode-java-debug/server/com.microsoft.java.debug.plugin-*.jar")
              },
            },
          }

          require('jdtls').start_or_attach(config)

          -- DAP setup (called after attach)
          require('jdtls.dap').setup_dap_main_class_configs()
        end,
      })
    '';
  };




}
