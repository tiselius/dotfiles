return {
    {
        "mfussenegger/nvim-dap",
        config = function()
            local dap = require("dap")

            -- Adapter: cpptools (OpenDebugAD7)
            dap.adapters.cppdbg = {
                id = "cppdbg",
                type = "executable",
                command =  "/home/tiselius/Desktop/extension/debugAdapters/bin/OpenDebugAD7",
                options = {
                    detached = false,
                },
            }

            -- Config for ASM
            dap.configurations.asm = {
                {
                    name = "Launch via cpptools",
                    type = "cppdbg",
                    request = "launch",
                    program = vim.fn.getcwd() .. "/main-asm",
                    cwd = vim.fn.getcwd(),
                    stopAtEntry = true,
                    MIMode = "gdb",
                    miDebuggerPath = "/usr/bin/gdb",
                    logging = {
                        trace = true,
                        engineLogging = true,
                    },
                    runInTerminal = true,  -- ensures proper TTY for GDB
                    args = function()
                        local input = vim.fn.input("Arguments: ")
                        return vim.split(input, " +")  -- split by spaces
                    end,
                },
            }
        end,
    },

    -- DAP UI
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio", -- required by dap-ui
        },
        config = function()
            local dapui = require("dapui")
            dapui.setup()
            
            -- Optional: open UI automatically on debug start
            local dap = require("dap")
            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end
        end,
    },

    -- Virtual text for variables, etc.
    {
        "theHamsta/nvim-dap-virtual-text",
        config = function()

local dap = require("dap")
local virt = require("nvim-dap-virtual-text")

dap.listeners.after.event_stopped["asm_registers"] = function(session)
    local regs = {"rax","rbx","rcx","rdx","rsi","rdi","rsp","rbp","rip"}
    for _, reg in ipairs(regs) do
        -- evaluate each register manually and show as virtual text
        local success, val = pcall(session.request, session, "evaluate", { expression = "$"..reg })
        if success and val then
            -- You can attach this to the current line, e.g., vim.api.nvim_buf_set_virtual_text
            -- Simplest: just print to command line for now
            print(reg .. " = " .. val.value)
        end
    end
end


        end,
    },
}


