extends Node2D

signal card_clicked(card_value)

@export var sprite: Sprite2D   # drag Sprite2D child here in Inspector
@export var card_value: int = 0
@export var card_width: float = 64  # manually set width of your card for positioning

func _ready():
	set_process_input(true)  # enables _input()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_global_mouse_position()
		if _is_mouse_over(mouse_pos):
			emit_signal("card_clicked", card_value)
			Global.game_controller.set_time_spectrum(card_value)
			
			# Disable input on this card while animating
			set_process_input(false)
			
			# Animate and remove after animation
			animate_to_center_and_remove()

func _is_mouse_over(mouse_pos: Vector2) -> bool:
	if not sprite or not sprite.texture:
		return false
	var size = Vector2(card_width, sprite.texture.get_height() * sprite.scale.y)
	var top_left = global_position - size / 2
	var rect = Rect2(top_left, size)
	return rect.has_point(mouse_pos)

func get_card_width() -> float:
	return card_width

func animate_to_center_and_remove():
	var screen_center = get_viewport().get_visible_rect().size / 2
	var tween = create_tween()

	# Move card to center
	tween.tween_property(self, "position", screen_center, 0.5)

	# Scale sprite
	tween.tween_property(sprite, "scale", Vector2(0.5, 1), 0.5)

	# Remove card AFTER all tweens finish
	tween.tween_callback(Callable(self, "_remove_card"))
	
func _remove_card():
	Global.game_controller.remove_card_from_inventory(card_value)
	Global.game_controller.time_card_menu.visible = false 
	queue_free()
