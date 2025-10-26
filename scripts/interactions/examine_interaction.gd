class_name ExamineInteraction
extends InteractionResource

## Simple interaction that displays description text

@export_multiline var description: String = "You examine the object closely."

func _init():
	interaction_name = "Examine"

func can_execute(actor: Node2D, target: Node2D) -> bool:
	# Examine can always be done
	return true

func execute(actor: Node2D, target: Node2D) -> void:
	# For now, just print - we'll hook up UI soon
	print("EXAMINE: " + description)
	
	# Show success message if we have one
	if on_success_message:
		print("MESSAGE: " + on_success_message)
