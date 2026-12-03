local day2 = require("day2")

local function SolveSample()
	print("- Samples")
	local samples = {
		"obbvb",
		"roygbv",
		"vbgyor",
		"vvvvvv",
	}
	for _, v in pairs(samples) do
		local distance = day2.RunProgram(v)
		print(distance, v)
	end
end

local function SolvePuzzle()
	print("- Puzzle")
	local contents = day2.ReadFile("day2/input.txt")
	local distance = day2.RunProgram(contents)
	print(distance, contents)
end

local function main()
	SolveSample()
	SolvePuzzle()
end

main()
