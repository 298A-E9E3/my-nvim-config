return {
    {
        "jbyuki/nabla.nvim",
        cond = true,
        dependencies = {
            "nvim-neo-tree/neo-tree.nvim",
            -- "williamboman/mason.nvim",
        },
        lazy = true,

        keys = function()
            return {
                {
                    "<leader>p",
                    ':lua require("nabla").popup()<cr>',
                    desc = "NablaPopUp",
                },
            }
        end,
    },

}
