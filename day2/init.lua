local p = {}

local waypoints = {
	"r",
	"o",
	"y",
	"g",
	"b",
	"v",
}
local wp_size = #waypoints

local function GetWaypoint(pos)
	local idx = math.fmod(pos, wp_size)
	if idx == 0 then -- account for fmod and 1-based indexing
		idx = wp_size
	end
	return waypoints[idx]
end

local function RunInstruction(pos, op)
	while true do
		local wp = GetWaypoint(pos)
		if wp == op then
			return pos
		end
		pos = pos + 1
	end
end

function p.RunProgram(s)
	local pos = 1
	local prev_op = waypoints[1] -- edge case for first iteration
	for i = 1, #s do
		local op = s:sub(i, i)
		if prev_op == op then -- same instruction in a row
			pos = pos + wp_size -- skip ahead by wp_size
		end
		prev_op = op
		pos = RunInstruction(pos, op)
	end
	return pos - 1
end

function p.ReadFile(path)
	local f = io.open(path)
	if f then
		return f:read("a")
	end
end

return p
