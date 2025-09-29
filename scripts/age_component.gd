extends Node
# This can be attached as a child node named "AgeComponent" to any Node2D

@export var owner_node: Node2D  # the Node2D this AgeComponent is controlling
@export var age: int = 0  # internal state

func increment_state(new_value: int) -> void:
	if age != new_value:
		var direction = new_value - age
		age = new_value
		if direction > 0:
			print(age, "FORWARDS")
		elif direction < 0:
			print(age, "BACKWARDS")
		_update_visuals()

func _update_visuals():
	if owner_node and owner_node.has_node("Sprite2D"):
		var sprite = owner_node.get_node("Sprite2D") as Sprite2D
		if (age < -2):
			sprite.visible = false
		if (age > -3):
			sprite.visible = true
		sprite.scale = Vector2.ONE * (1 + age * 0.1)
