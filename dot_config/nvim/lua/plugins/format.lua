return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      arduino = { "clang-format" },
    },
    formatters = {
      ["clang-format"] = {
        prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4, ColumnLimit: 0}" },
      },
    },
  },
}
