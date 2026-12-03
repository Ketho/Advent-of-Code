local day2 = require("day2")

-- lets just hardcode the mostly reversed string manually
local wp_order = {
	r = 1,
	v = 2,
	b = 3,
	g = 4,
	y = 5,
	o = 6,
}

local function SortWaypoints(a, b)
	if a ~= b then
		return wp_order[a] < wp_order[b]
	end
end

local function Rearrange(s)
	local t = {}
	for i = 1, #s do
		local char = s:sub(i, i)
		table.insert(t, char)
	end
	table.sort(t, SortWaypoints)
	return table.concat(t)
end

local function PrintResult(program)
	local distance = day2.RunProgram(program)
	print(distance, program)
end

local function SolveSample()
	local samples = {
		"vrvbvg",
		"groovyyoyo",
		"roygbvroygbvroygbv",
	}
	for i, v in pairs(samples) do
		print(string.format("- Sample %d", i))
		PrintResult(v)
		local prog = Rearrange(v)
		PrintResult(prog)
	end
end

local function SolvePuzzle()
	print("- Puzzle")
	local contents = day2.ReadFile("day2/input.txt")
	local prog = Rearrange(contents)
	PrintResult(prog)
end

local function main()
	SolveSample()
	SolvePuzzle()
end

main()
