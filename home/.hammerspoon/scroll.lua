---@diagnostic disable-next-line: undefined-global
local hs = hs

local M = {} -- Module

local FRACTION = 1 / 3 -- of the window height per step

local function target(window) -- parks the pointer out of the way but over this window, so scrolling hits it
	local frame = window:frame()
	local target = hs.geometry.point(math.floor(frame.x + frame.w) - 16, math.floor(frame.y + frame.h) - 64)
	local pointer = hs.mouse.absolutePosition()
	if math.floor(pointer.x) == target.x and math.floor(pointer.y) == target.y then return end
	hs.mouse.absolutePosition(target)
end

function M.step(direction) -- 1 = down, -1 = up
	local window = hs.window.focusedWindow()
	local frame = window:frame()
	target(window)
	local delta = -direction * math.floor(frame.h * FRACTION) -- fractions are silently sent as 0
	hs.eventtap.scrollWheel({ 0, delta }, {}, "pixel")
end

return M
