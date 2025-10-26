class_name ObjectState
extends Resource

## Represents a single state property (like wetness, power, open/closed)

@export var state_name: String = ""  # e.g., "wetness", "power", "door"
@export var current_value: String = ""  # e.g., "wet", "on", "open"
@export var possible_values: Array[String] = []  # All valid values for this state

func set_value(new_value: String) -> bool:
	if new_value in possible_values:
		current_value = new_value
		return true
	push_warning("Invalid state value: " + new_value + " for state: " + state_name)
	return false

func get_value() -> String:
	return current_value

func is_value(check_value: String) -> bool:
	return current_value == check_value
