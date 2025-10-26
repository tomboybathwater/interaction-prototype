class_name Player
extends CharacterBody2D

## Basic player controller with interaction detection

@export var move_speed: float = 200.0
@export var interaction_key: String = "interact"  # Set this in Input Map
@export var interaction_detection_radius: float = 60.0

var nearby_interactables: Array[InteractableComponent] = []
var closest_interactable: InteractableComponent = null

@onready var detection_area: Area2D = $InteractionDetectionArea
@onready var detection_shape: CollisionShape2D = $InteractionDetectionArea/CollisionShape2D

func _ready():
	# Set up the detection area
	if detection_area:
		detection_area.body_entered.connect(_on_body_entered)
		detection_area.body_exited.connect(_on_body_exited)
	
	# Set detection radius
	if detection_shape and detection_shape.shape is CircleShape2D:
		detection_shape.shape.radius = interaction_detection_radius

func _physics_process(delta):
	# Simple 8-directional movement
	var input_vector = Vector2.ZERO
	input_vector.x = Input.get_axis("ui_left", "ui_right")
	input_vector.y = Input.get_axis("ui_up", "ui_down")
	
	if input_vector.length() > 0:
		input_vector = input_vector.normalized()
	
	velocity = input_vector * move_speed
	move_and_slide()
	
	# Update closest interactable
	_update_closest_interactable()

func _unhandled_input(event):
	if event.is_action_pressed(interaction_key):
		if closest_interactable:
			_interact_with(closest_interactable)

func _update_closest_interactable():
	if nearby_interactables.is_empty():
		closest_interactable = null
		return
	
	var closest_distance = INF
	var closest = null
	
	for interactable in nearby_interactables:
		if not is_instance_valid(interactable):
			continue
		var distance = global_position.distance_to(interactable.global_position)
		if distance < closest_distance and distance <= interactable.interaction_range:
			closest_distance = distance
			closest = interactable
	
	closest_interactable = closest

func _interact_with(interactable: InteractableComponent):
	# For now, just use the default interaction or first available
	var interaction = interactable.default_interaction
	if not interaction and not interactable.interactions.is_empty():
		interaction = interactable.interactions[0]
	
	if interaction:
		interactable.execute_interaction(interaction, self)

func _on_body_entered(body: Node2D):
	var interactable = _get_interactable_component(body)
	if interactable and interactable not in nearby_interactables:
		nearby_interactables.append(interactable)

func _on_body_exited(body: Node2D):
	var interactable = _get_interactable_component(body)
	if interactable:
		nearby_interactables.erase(interactable)

func _get_interactable_component(node: Node) -> InteractableComponent:
	# Check if the node itself is an InteractableComponent
	if node is InteractableComponent:
		return node
	# Check if node has an InteractableComponent child
	for child in node.get_children():
		if child is InteractableComponent:
			return child
	return null
