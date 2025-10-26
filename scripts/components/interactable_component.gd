class_name InteractableComponent
extends Node2D

## Makes any object interactable - attach this to any object you want the player to interact with

@export var interaction_range: float = 50.0
@export var interactions: Array[InteractionResource] = []
@export var default_interaction: InteractionResource
@export var states: Array[ObjectState] = []

signal interaction_executed(interaction: InteractionResource, actor: Node2D)
signal state_changed(state_name: String, old_value: String, new_value: String)

## Get a specific state by name
func get_state(state_name: String) -> ObjectState:
	for state in states:
		if state.state_name == state_name:
			return state
	return null

## Check if object has a state
func has_state(state_name: String) -> bool:
	return get_state(state_name) != null

## Get current value of a state
func get_state_value(state_name: String) -> String:
	var state = get_state(state_name)
	if state:
		return state.get_value()
	return ""

## Set a state value (emits signal if successful)
func set_state_value(state_name: String, new_value: String) -> bool:
	var state = get_state(state_name)
	if state:
		var old_value = state.get_value()
		if state.set_value(new_value):
			state_changed.emit(state_name, old_value, new_value)
			return true
	return false

## Check if state has specific value
func is_state(state_name: String, value: String) -> bool:
	var state = get_state(state_name)
	if state:
		return state.is_value(value)
	return false

## Get all interactions that can currently be executed
func get_available_interactions(actor: Node2D) -> Array[InteractionResource]:
	var available: Array[InteractionResource] = []
	for interaction in interactions:
		if interaction and interaction.can_execute(actor, get_parent()):
			available.append(interaction)
	return available

## Execute an interaction
func execute_interaction(interaction: InteractionResource, actor: Node2D) -> void:
	if interaction.can_execute(actor, get_parent()):
		interaction.execute(actor, get_parent())
		interaction_executed.emit(interaction, actor)
