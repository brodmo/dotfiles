---@diagnostic disable-next-line: undefined-global
local hs = hs

local M = {} -- Module

local FRACTION = 1 / 3 -- of the window height per step

function M.step(direction) -- 1 = down, -1 = up
	local frame = hs.window.focusedWindow():frame()
	local delta = -direction * math.floor(frame.h * FRACTION) -- fractions are silently sent as 0
	local pointer = hs.mouse.absolutePosition()
	if hs.geometry.point(pointer):inside(frame) then
		hs.eventtap.scrollWheel({ 0, delta }, {}, "pixel")
		return
	end
	hs.mouse.absolutePosition(frame.center) -- scroll events go to the window under the pointer
	hs.eventtap.scrollWheel({ 0, delta }, {}, "pixel")
	hs.mouse.absolutePosition(pointer) -- put it back
end

return M
