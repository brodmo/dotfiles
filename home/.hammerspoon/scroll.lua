---@diagnostic disable-next-line: undefined-global
local hs = hs

local M = {} -- Module

local FRACTION = 1 / 3 -- of the window height per step

function M.step(direction) -- 1 = down, -1 = up
	local frame = hs.window.focusedWindow():frame()
	local delta = -direction * math.floor(frame.h * FRACTION) -- fractions are silently sent as 0
	hs.eventtap.scrollWheel({ 0, delta }, {}, "pixel") -- goes to whatever is under the pointer
end

return M
