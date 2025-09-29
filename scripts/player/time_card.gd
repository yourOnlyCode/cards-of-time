extends Node2D

@export var card_scene: PackedScene
@export var card_container: Node2D
@export var bottom_margin: float = 50
@export var spacing: float = 75
var card_width: int
var card_count
var card_inventory 

@onready var backdrop: Sprite2D = $Backdrop

func _ready():
	print("CardManager ready, container:", card_container, "scene:", card_scene)
	print("cards ready")
	visible = false
	card_width = 64
	var screen_size = get_viewport().get_visible_rect().size
	var tex_size = backdrop.texture.get_size()
	# Scale the sprite to fill the screen
	backdrop.scale = Vector2(screen_size.x / tex_size.x, screen_size.y / tex_size.y)
	# Position at the center of the screen
	backdrop.position = screen_size / 2
	# Semi-transparent black (50% opacity)
	$Backdrop.modulate = Color(0, 0, 0, 0.5)

func spawn_cards():
	card_inventory = Global.game_controller.time_card_inventory
	card_count = Global.game_controller.time_card_inventory.size()
	if not card_scene or not card_container:
		push_error("Card scene or container not assigned!")
		return

	for child in card_container.get_children():
		child.queue_free()

	var screen_size = get_viewport().get_visible_rect().size

	var total_width = card_count * card_width + (card_count - 1) * spacing
	var start_x = (screen_size.x - total_width) / 2

	for i in range(card_count):
		var new_card = card_scene.instantiate()
		new_card.card_value = card_inventory[i]
		card_container.add_child(new_card)

		var x_pos = start_x + i * (card_width + spacing) + card_width / 2
		var y_pos = screen_size.y - bottom_margin - card_width / 2  # approximate height same as width
		new_card.position = Vector2(x_pos, y_pos)

		new_card.connect("card_clicked", Callable(self, "_on_card_clicked"))

func _input(_event):
	if Input.is_action_just_pressed("time_card"):
		if Global.game_controller:
			spawn_cards()
			var menu = Global.game_controller.time_card_menu
			menu.visible = not menu.visible
