class_name Day4
extends Node


const DAY := 4
const USE_REAL_INPUT := true


func _ready() -> void:
	#var utils := Utils.new()
	#var input = utils.get_input_lines_string(DAY, USE_REAL_INPUT)
	#var solution = solve(input)
		#
	#print("PART 1: ", solution[0])
	#print("PART 2: ", solution[1])
	#print("------------------------ DAY ", DAY, "\n")
	pass


func solve(input: Array) -> Array[int]:
	var instructions: Array[int] = [0, 0]
	var barcode := ""

	for line in input:
		barcode += line
		instructions[0] += get_minimum_pattern(line)
	
	instructions[1] = get_minimum_pattern(barcode)
	return instructions


func is_valid_pattern(line: String, size: int) -> bool:
	var pattern_one = line.substr(0, size)
	for i in range(size, line.length(), size):
		var pattern_two = line.substr(i, size)
		for letter in pattern_two.length():
			if letter >= line.length():
				break
			
			if pattern_two[letter] == "?":
				continue
			
			if pattern_one[letter] == "?":
				pattern_one[letter] = pattern_two[letter]
				continue
			
			if pattern_one[letter] != pattern_two[letter]:
				return false
	return true


func get_minimum_pattern(line: String) -> int:
	for size in range(1, line.length()):
		if is_valid_pattern(line, size):
			return size
	return line.length()
