class_name Day1
extends Node

@export var utils: Utils

const DAY := 1
const USE_REAL_INPUT := true


func _ready() -> void:
	var input = utils.get_input_lines_int()
	
	print("PART 1: ", solve(input)[0])
	print("PART 2: ", solve(input)[1])


func solve(input: Array) -> Array[int]:
	var items: Dictionary[int, int] = {}
	var max_amount := 0
	
	for id: int in input:
		var count: int = items.get(id, 0) + 1
		items[id] = count
		max_amount = max(max_amount, count)
			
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
