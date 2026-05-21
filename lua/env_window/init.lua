local M = {}
local win = nil

local function center_in(outer, inner)
	return (outer - inner) / 2
end

--- @return vim.api.keyset.win_config
local function win_config()
	local width = math.min(math.floor(vim.o.columns * 0.8), 130)
	local height = math.min(math.floor(vim.o.lines * 0.8), 35)

	return {
		relative = "editor",
		width = width,
		height = height,
		col = center_in(vim.o.columns, width),
		row = center_in(vim.o.lines, height + 2), -- 2 to account for cmd height
		border = "rounded",
		title = { { "  ", [[SnacksPickerFile]] }, { " .env " } },
		title_pos = "center",
		footer = { { " " }, { " q ", [[SnacksProfilerIconInfo]] }, { " close ", [[SnacksProfilerBadgeInfo]] }, { " " } },
		footer_pos = "center",
	}
end

local function open_floating_file(target_file)
	if vim.fn.filereadable(target_file) == 0 then
		vim.notify("File does not exist: " .. target_file, vim.log.levels.ERROR)
		return
	end

	local buf = vim.fn.bufnr(target_file, true)

	if buf == -1 then
		buf = vim.api.nvim_create_buf(false, false)
		vim.api.nvim_buf_set_name(buf, target_file)
	end

	vim.bo[buf].swapfile = false

	win = vim.api.nvim_open_win(buf, true, win_config())

	vim.api.nvim_buf_set_keymap(buf, "n", "q", "<cmd>close<CR>", { nowait = true, noremap = true, silent = true })
end

local function check_env_file_in_cwd()
	if win and vim.api.nvim_win_is_valid(win) then
		vim.api.nvim_win_close(win, true)
	end

	local cwd = vim.fn.getcwd()
	local env_file = cwd .. "/.env"
	if vim.fn.filereadable(env_file) == 1 then
		open_floating_file(env_file)
	else
		vim.notify("No .env file found in current directory", vim.log.levels.INFO)
	end
end

local function setup_user_commands()
	vim.api.nvim_create_user_command("EnvWindow", function()
		check_env_file_in_cwd()
	end, { desc = "Open .env file in floating window if it exists in cwd" })
end

M.setup = function()
	setup_user_commands()
end

return M
