class_name MetadataComponent
extends Node

## Stores all identity and descriptive information about an object

# Basic Identity
@export var display_name: String = "Object"
@export var short_description: String = ""
@export_multiline var full_description: String = ""

# Contextual Descriptions (for future use)
@export_group("Contextual Descriptions")
@export_multiline var world_description: String = ""
@export_multiline var inventory_description: String = ""

# Categorization
@export_group("Classification")
@export var category: String = "misc"
@export var tags: Array[String] = []

## Get the appropriate description based on context
func get_description(context: String = "world") -> String:
	match context:
		"world":
			if world_description:
				return world_description
		"inventory":
			if inventory_description:
				return inventory_description
	
	# Fallback to full description
	return full_description if full_description else short_description

## Get the display name
func get_display_name() -> String:
	return display_name

## Check if object has a specific tag
func has_tag(tag: String) -> bool:
	return tag in tags
