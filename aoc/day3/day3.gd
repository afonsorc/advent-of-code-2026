class_name Day3
extends Node


const DAY := 3
const USE_REAL_INPUT := true
const TREE := "#"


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
	var size = input.size()
	var squares := 0
	var rotated := 0
	
	for row in size:
		for col in size:
			if not input[row][col] == TREE:
				continue
										
			var top := Vector2i(row, col)
			for sub_row in range(row + 1, size):
				for sub_col in range(col + 1, size):
					if not is_tree(input, Vector2i(sub_row, sub_col)):
						continue
					
					var right := Vector2i(sub_row, sub_col)
					var distance := right - top
					
					# upright square
					if (distance.x == distance.y
							and is_tree(input, Vector2i(top.x, right.y))
							and is_tree(input, Vector2i(right.x, top.y))):
						squares += 1

					var offset := Vector2i(distance.y, -distance.x)
					if (not is_out_of_bounds(top + offset, size)
							and not is_out_of_bounds(right + offset, size)
							and is_tree(input, top + offset)
							and is_tree(input, right + offset)):
						rotated += 1
			
	return [squares, squares + rotated]


func is_tree(input: Array, pos: Vector2i) -> bool:
	return input[pos.x][pos.y] == TREE


func is_out_of_bounds(pos: Vector2i, size: int) -> bool:
	return pos.x < 0 or pos.y < 0 or pos.x >= size or pos.y >= size 
