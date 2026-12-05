class_name Day1
extends Node


const DAY := 1
const USE_REAL_INPUT := true


func _ready() -> void:
	#var utils := Utils.new()
	#var input = utils.get_input_lines_int(DAY, USE_REAL_INPUT)
	#var solution = solve(input)
		#
	#print("PART 1: ", solution[0])
	#print("PART 2: ", solution[1])
	#print("------------------------ DAY ", DAY, "\n")
	pass

func solve(input: Array) -> Array[int]:
	var items: Dictionary[int, int] = {}
	var max_amount := 0
	
	for id: int in input:
		items[id] = items.get(id, 0) + 1
		max_amount = max(max_amount, items[id])
			
	var gizmos := get_needed_items(items, range(max_amount, 0, -1))
	var thingamajigs := get_needed_items(items, range(max_amount + 1))	
	return [gizmos, thingamajigs]


func get_needed_items(items: Dictionary[int, int], common_range: Array) -> int:
	var found: Array[int] = []
	for count: int in common_range:
		for id: int in items:
			if items[id] == count:
				found.append(id)
				if found.size() >= 3:
					return found[0] * found[1] * found[2]
	return 0
