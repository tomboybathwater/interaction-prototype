class_name InteractionResource
extends Resource

## Base class for all interactions

@export var interaction_name: String = "Interact"
@export var icon: Texture2D  # Optional, for UI later
@export_multiline var on_success_message: String = ""
@export_multiline var on_failed_message: String = ""

## Override this to check if the interaction can be executed
func can_execute(actor: Node2D, target: Node2D) -> bool:
	return true

## Override this to perform the actual interaction
func execute(actor: Node2D, target: Node2D) -> void:
	push_warning("execute() not implemented for " + interaction_name)
