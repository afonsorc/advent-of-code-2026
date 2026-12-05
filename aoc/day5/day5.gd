class_name Day5
extends Node


const DAY := 5
const USE_REAL_INPUT := true


func _ready() -> void:
	var utils := Utils.new()
	var input = utils.get_input_lines_string(DAY, USE_REAL_INPUT)
	var solution = solve(input)
	
	print("PART 1: ", solution[0])
	print("PART 2: ", solution[1])
	print("------------------------ DAY ", DAY, "\n")


func solve(input: Array) -> Array[int]:
	var instructions = input[0].split(" ")
	return [bfs(instructions, 3, -1), bfs(instructions, -1, 9999)]


func bfs(instructions: Array[String], max_clicks: int, max_number: int) -> int:
	var numbers: Dictionary[int, bool] = {}
	var queue: Array = [[0, 0]]
	var sum := 0	
	
	while queue:
		var current: Array = queue.pop_front()
		var number: int = current[0]
		var clicks: int = current[1]
		numbers[number] = true
		
		if max_clicks >= 0 and clicks >= max_clicks:
			continue
	
		for instruction in instructions:
			var result := calculate_result(number, instruction)
			
			if max_number >= 0 and result > max_number:
				continue
			
			if not numbers.has(result) :
				numbers[result] = true
				queue.append([result, clicks + 1])
				sum += result
	
	return sum
	

func calculate_result(current: int, instruction: String) -> int:
	if instruction.contains("*"):
		return current * int(instruction[2])
	elif instruction.contains("/"):
		return current / int(instruction[2])
	elif instruction.contains("->"):
		return int(str(current).replace(instruction[1], instruction[4]))
	elif instruction.contains("oct"):
		return int(String.num_int64(current, 8))
	elif instruction.contains("bksp"):
		return int(str(current).left(-1))
	else:
		return int(str(current) + instruction[1])
