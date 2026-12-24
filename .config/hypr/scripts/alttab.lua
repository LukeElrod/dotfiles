local M = {}

local openedByAltTab = false

local function object_value(value, key)
	if value == nil then
		return nil
	end

	local ok, result = pcall(function()
		return value[key]
	end)

	return ok and result or nil
end

local function selection_state()
	local workspaceId = object_value(hl.get_active_workspace(), "id")
	local windowAddress = object_value(hl.get_active_window(), "address")
	return tostring(workspaceId) .. ":" .. tostring(windowAddress)
end

local function navigate_to_end(direction)
	local previousState
	local maxSteps = #(hl.get_windows() or {}) + #(hl.get_workspaces() or {}) + 1

	for _ = 1, maxSteps do
		local currentState = selection_state()
		if currentState == previousState then
			return
		end

		previousState = currentState
		hl.plugin.scrolloverview.navigate(direction)
	end
end

local function cycle(direction, opposite)
	hl.config({
		plugin = {
			scrolloverview = {
				layout = "horizontal",
				scale = 0.3,
			},
		},
	})
	hl.plugin.scrolloverview.overview("on")
	openedByAltTab = true

	local previousState = selection_state()
	hl.plugin.scrolloverview.navigate(direction)

	if selection_state() == previousState then
		navigate_to_end(opposite)
	end
end

function M.next()
	cycle("right", "left")
end

function M.previous()
	cycle("left", "right")
end

function M.close()
	if openedByAltTab then
		local action = hl.plugin.scrolloverview.overview("off")
		if type(action) == "function" then
			action()
		end
		openedByAltTab = false
	end
end

local ALT_L_KEYCODE = 64
local ALT_R_KEYCODE = 108

hl.on("input.keyboard.key", function(keycode, _, state)
	if not openedByAltTab or state ~= 0 then
		return
	end

	local altLDown = keycode ~= ALT_L_KEYCODE and hl.is_key_down("Alt_L")
	local altRDown = keycode ~= ALT_R_KEYCODE and hl.is_key_down("Alt_R")
	if not (altLDown or altRDown) then
		M.close()
	end
end)

return M
