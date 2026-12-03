local function ReadFile(path)
	local f = io.open(path)
	if f then
		return f:read("a")
	end
end

local function ParseNumbers(str)
	local t = {}
	for v in str:gmatch("%d+") do
		table.insert(t, v)
	end
	return t
end

local function CountList(arr)
	local t = {}
	for _, v in pairs(arr) do
		t[v] = (t[v] or 0) + 1
	end
	return t
end

local function SortList(arr, bigger)
	local t = {}
	for k, v in pairs(arr) do
		table.insert(t, {k, v})
	end
	local sort_big = function(a, b) return a[2] > b[2] end
	local sort_small = function(a, b) return a[2] < b[2] end
	table.sort(t, bigger and sort_big or sort_small)
	return t
end

local function GetResult(tbl)
	local res = 1
	for i = 1, 3 do
		res = res * tbl[i][1]
	end
	return res
end

local function Solve(number_list)
	local counted = CountList(number_list)

	local sorted1 = SortList(counted, true)
	local answer1 = GetResult(sorted1)
	print("day1: part1", answer1)

	local sorted2 = SortList(counted)
	local answer2 = GetResult(sorted2)
	print("day1: part2", answer2)
end

local function SolveSample()
	print("- Sample")
	local sample = {
		57,
		57,
		55,
		57,
		76,
		78,
		57,
		45,
		43,
		78,
		43,
		76,
		43,
		78,
		57,
		45,
		57,
		76,
		43,
		43,
		76,
	}
	Solve(sample)
end

local function SolvePuzzle()
	print("- Puzzle")
	local contents = ReadFile("day1/input.txt")
	local number_list = ParseNumbers(contents)
	Solve(number_list)
end

local function main()
	SolveSample()
	SolvePuzzle()
end

main()
