class_name Utils
extends Node


@export var day: Node


func load_from_file() -> String:
	var input_file := "input.txt"
	if not day.USE_REAL_INPUT:
		input_file = "example.txt"
			
	var input_file_path := "res://day" + str(day.DAY) + "/input/" + input_file
	var file = FileAccess.open(input_file_path, FileAccess.READ)
	if file == null:
		push_error("Failed to open input file")
		
	return file.get_as_text()


func get_input_lines_string() -> Array[String]:
	var input: Array[String] = []
	var text = load_from_file()
	for line in text.split("\n"):
		input.append(line)
	input.remove_at(-1)
	return input


func get_input_lines_int() -> Array[int]:
	var input: Array[int] = []
	var text = load_from_file()
	for line in text.split("\n"):
		input.append(int(line))
	input.remove_at(-1)
	return input
