return {
  "mrcjkb/rustaceanvim",
  init = function()
    local bin = vim.fn.expand("~/.cargo/bin")
    if vim.fn.executable("rust-analyzer") == 0 and vim.fn.executable(bin .. "/rust-analyzer") == 1 then
      vim.env.PATH = vim.env.PATH .. ":" .. bin
    end
  end,
}
