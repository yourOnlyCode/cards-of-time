extends Node2D
# This node is the parent of all objects that should respond to time_spectrum

@onready var children_with_age: Array = []

func _ready():
	# Gather all child nodes that have AgeComponent
	for child in get_children():
		if child.has_node("AgeComponent"):
			children_with_age.append(child.get_node("AgeComponent"))
	
	# Connect a single signal from GameController
	Global.game_controller.connect("time_spectrum_changed", Callable(self, "_on_time_spectrum_changed"))
	print("time spectrum connected from environment")

func _on_time_spectrum_changed(new_value: int) -> void:
	# Update all AgeComponents
	for age_component in children_with_age:
		age_component.increment_state(new_value)
		print("TREE AGE: ", new_value)
