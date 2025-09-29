extends Control

func _unhandled_input(event: InputEvent) -> void:
	if event.is_pressed():
		if Global.game_controller != null:
			Global.game_controller.change_2d_scene("res://Scenes/game.tscn")
			print("WORKING")
		else:
			print("Error: Global.game_controller is null")
