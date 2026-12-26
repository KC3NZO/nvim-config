-- Our versions of three Snacks explorer actions. They are based on the originals in
-- snacks/explorer/actions.lua, so compare them after a big Snacks update.

local M = {}

local Snacks = require("snacks")
local Actions = require("snacks.explorer.actions")
local Tree = require("snacks.explorer.tree")

local uv = vim.uv or vim.loop

-- Asks in a picker instead of the default confirm prompt
---@param picker snacks.Picker
function M.explorer_del(picker)
	local paths = vim.tbl_map(Snacks.picker.util.path, picker:selected({ fallback = true }))
	if #paths == 0 then
		return
	end

	local what = #paths == 1 and vim.fn.fnamemodify(paths[1], ":p:~:.") or #paths .. " files"

	Snacks.picker({
		title = "Delete " .. what .. "?",

		prompt = "  ",
		layout = { preset = "select" },

		items = {
			{ text = "Cancel", action = "cancel" }, -- first, so that <CR> alone never deletes
			{ text = "Yes, delete", action = "delete" },
		},
		format = "text",

		confirm = function(p, item)
			p:close()

			if item and item.action == "delete" then
				for _, path in ipairs(paths) do
					local ok, err = Actions.trash(path)
					if ok then
						Snacks.bufdelete({ file = path, force = true })
					else
						Snacks.notify.error("Failed to delete `" .. path .. "`:\n" .. err)
					end
					Tree:refresh(vim.fs.dirname(path))
				end

				picker.list:set_selected() -- clear selection
			end

			vim.schedule(function()
				picker:focus()
				Actions.update(picker)
			end)
		end,
	})
end

---@param picker snacks.Picker
function M.explorer_add(picker)
	Snacks.input({
		icon = " ",
		prompt = 'Add a new file or directory (directories end with a "/")',
	}, function(value)
		if not value or value:find("^%s$") then
			return
		end

		local path = svim.fs.normalize(picker:dir() .. "/" .. value)
		local is_file = value:sub(-1) ~= "/"
		local dir = is_file and vim.fs.dirname(path) or path

		if is_file and uv.fs_stat(path) then
			Snacks.notify.warn("File already exists:\n- `" .. path .. "`")
			return
		end

		vim.fn.mkdir(dir, "p")

		if is_file then
			io.open(path, "w"):close()
		end

		Tree:open(dir)
		Tree:refresh(dir)

		Actions.update(picker, { target = path })
	end)
end

-- Copies the selected files into the current directory. With nothing selected, it asks for a
-- new name and copies the file under the cursor.
---@param picker snacks.Picker
function M.explorer_copy(picker, item)
	if not item then
		return
	end
	---@type string[]
	local paths = vim.tbl_map(Snacks.picker.util.path, picker:selected())
	if #paths > 0 then
		local dir = picker:dir()
		Snacks.picker.util.copy(paths, dir)
		picker.list:set_selected() -- clear selection
		Tree:refresh(dir)
		Tree:open(dir)
		Actions.update(picker, { target = dir })
		return
	end

	Snacks.input({
		icon = " ",
		prompt = "Copy to ?",
	}, function(value)
		if not value or value:find("^%s$") then
			return
		end
		local dir = vim.fs.dirname(item.file)
		local to = svim.fs.normalize(dir .. "/" .. value)
		if uv.fs_stat(to) then
			Snacks.notify.warn("File already exists:\n- `" .. to .. "`")
			return
		end
		Snacks.picker.util.copy_path(item.file, to)
		Tree:refresh(vim.fs.dirname(to))
		Actions.update(picker, { target = to })
	end)
end

return M
