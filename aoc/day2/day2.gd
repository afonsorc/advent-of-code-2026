class_name Day2
extends Node


const DAY := 2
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
	var waypoints: Dictionary[String, int] = { "r": 6, "v": 5, "b": 4, "g": 3,  "y": 2, "o": 1 }
	var frequency: Dictionary[String, int] = {}
	var distance: Array[int] = [0, 0]
	var num_waypoints := 6
	var previous_stop := "r"

	for stop: String in input[0]:
		frequency[stop] = frequency.get(stop, 0) + 1
		distance[0] += get_step(waypoints[stop], waypoints[previous_stop], num_waypoints)
		previous_stop = stop

	previous_stop = "r"
	for stop: String in waypoints:
		if frequency.has(stop):
			distance[1] += num_waypoints * (frequency[stop] - 1)
			distance[1] += get_step(waypoints[stop], waypoints[previous_stop], num_waypoints)
			previous_stop = stop
				
	return distance


func get_step(to: int, from: int, max_step: int) -> int:
	var step = to - from
	return step + max_step if step <= 0 else step
