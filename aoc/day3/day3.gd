class_name Day3
extends Node


const DAY := 3
const USE_REAL_INPUT := true
const TREE := "#"


func _ready() -> void:
	var utils := Utils.new()
	var input = utils.get_input_lines_string(DAY, USE_REAL_INPUT)
	var solution = solve(input)
		
	print("PART 1: ", solution[0])
	print("PART 2: ", solution[1])
	print("------------------------ DAY ", DAY, "\n")


func solve(input: Array) -> Array[int]:
	var top_tree: Array[int] = [0, 0]
	var right_tree: Array[int] = [0, 0]
	var squares := 0
	var rotated := 0
	
	for row in input.size():
		for col in input.size():
			if not input[row][col] == TREE:
				continue
										
			top_tree = [row, col]
			for sub_row in range(row + 1, input.size()):
				for sub_col in range(col + 1, input.size()):
					if not input[sub_row][sub_col] == TREE:
						continue
					
					right_tree = [sub_row, sub_col]
					var distance = [sub_row - row, sub_col - col]
					
					# upright square
					if distance[0] == distance[1]:
						if input[top_tree[0]][right_tree[1]] == TREE and input[right_tree[0]][top_tree[1]] == TREE:
							squares += 1
					
					var other_tree = [top_tree[0] + distance[1], top_tree[1] - distance[0]]
					var another_tree = [right_tree[0] + distance[1], right_tree[1] - distance[0]]
					
					if is_out_of_bounds(other_tree, input.size()) or is_out_of_bounds(another_tree, input.size()):
						continue
					
					if input[other_tree[0]][other_tree[1]] == TREE and input[another_tree[0]][another_tree[1]] == TREE:
							rotated += 1
			
	return [squares, squares + rotated]


func is_out_of_bounds(coords: Array, size: int) -> bool:
	return coords[0] < 0 or coords[1] < 0 or coords[0] >= size or coords[1] >= size 
