class_name Utils
extends RefCounted


func load_from_file(day: int, real_input: bool) -> String:
	var input_file := "input.txt"
	if not real_input:
		input_file = "example.txt"
			
	var input_file_path := "res://aoc/day" + str(day) + "/input/" + input_file
	var file = FileAccess.open(input_file_path, FileAccess.READ)
	if file == null:
		push_error("Failed to open input file")
		
	return file.get_as_text()


func get_input_lines_string(day: int, real_input: bool) -> Array[String]:
	var input: Array[String] = []
	var text = load_from_file(day, real_input)
	for line in text.split("\n"):
		input.append(line)
	input.remove_at(-1)
	return input


func get_input_lines_int(day: int, real_input: bool) -> Array[int]:
	var input: Array[int] = []
	var text = load_from_file(day, real_input)
	for line in text.split("\n"):
		input.append(int(line))
	input.remove_at(-1)
	return input
