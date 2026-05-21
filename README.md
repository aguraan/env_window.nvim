# env_window.nvim

Open the current working directory's `.env` file in a floating window.

## Installation

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "aguraan/env_window.nvim",
  config = function()
    require("env_window").setup()
  end,
}
```

## Optional Keymap

```lua
{
  "aguraan/env_window.nvim",
  keys = {
    { "<leader>ew", "<cmd>EnvWindow<CR>", desc = "Open .env window" },
  },
  config = function()
    require("env_window").setup()
  end,
}
```

## Usage

Run:

```vim
:EnvWindow
```

If a `.env` file exists in the current working directory, it opens in a floating
window. Press `q` inside the window to close it.
