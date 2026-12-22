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
		hl.plugin.scrolloverview.overview("off")
		openedByAltTab = false
	end
end

return M
