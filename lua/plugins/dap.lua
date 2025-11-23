return {
  {
    "mfussenegger/nvim-dap",
    dependencies = { "nvim-dap-ui" },
  },
  {
    "leoluz/nvim-dap-go",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      require("dap-go").setup()
      local dap = require("dap")

      -- Keymaps
      vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { noremap = true })
      vim.keymap.set("n", "<leader>dc", dap.continue, { noremap = true })
      vim.keymap.set("n", "<leader>dn", dap.step_over, { noremap = true })
      vim.keymap.set("n", "<leader>di", dap.step_into, { noremap = true })
      vim.keymap.set("n", "<leader>do", dap.step_out, { noremap = true })
      vim.keymap.set("n", "<leader>dt", dap.terminate, { noremap = true })
    end,
  },
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    config = function()
      local dapui = require("dapui")
      local dap = require("dap")

      dapui.setup()

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      vim.keymap.set("n", "<leader>du", dapui.toggle, { noremap = true })
    end,
  },
}
