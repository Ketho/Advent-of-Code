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

local function SortList(arr)
	local t = {}
	for k, v in pairs(arr) do
		table.insert(t, {k, v})
	end
	table.sort(t, function(a, b)
		return a[2] > b[2]
	end)
	return t
end

local function GetTopThreeMult(tbl)
	local res = 1
	for i = 1, 3 do
		res = res * tbl[i][1]
	end
	return res
end

local function GetBottomThreeMult(tbl)
	local res = 1
	for i = #tbl, #tbl-2, -1 do
		res = res * tbl[i][1]
	end
	return res
end

local function Solve(number_list)
	local counted = CountList(number_list)
	local sorted = SortList(counted)
	-- for k, v in pairs(sorted) do
	-- 	print(k, v[1], v[2])
	-- end
	local answer1 = GetTopThreeMult(sorted)
	print("day1: part1", answer1)

	local answer2 = GetBottomThreeMult(sorted)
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
