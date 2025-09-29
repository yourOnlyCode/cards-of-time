class_name GameController extends Node

@export var world_3d : Node3D
@onready var world_2d : Node2D = $World2D

@onready var gui : CanvasLayer = $GUI
@onready var time_card_menu : Node2D = $GUI/TimeCard

var time_card_inventory = [-1, -2, 1, 2]

var current_3d_scene
var current_2d_scene
var current_gui_scene

signal time_spectrum_changed(new_value)

var _time_spectrum: int = 0

func _ready() -> void:
	Global.game_controller = self
	#current_2d_scene = $World2D
	load_level("res://scenes/maps/home.tscn")

func is_gui_open() -> bool:
	for child in gui.get_children():
		if child.visible:
			return true
	return false
	
func set_time_spectrum(value):
	_time_spectrum = _time_spectrum + value
	emit_signal("time_spectrum_changed", _time_spectrum)

func get_time_spectrum() -> int:
	return _time_spectrum
	
func remove_card_from_inventory(card_value: int) -> void:
	if time_card_inventory.has(card_value):
		time_card_inventory.erase(card_value)
		print("Removed card:", card_value, "Inventory now:", time_card_inventory)
	
func unload_level():
	if is_instance_valid(current_2d_scene):
		current_2d_scene.queue_free()
	current_2d_scene = null

func load_level(level_name: String, unload: bool = true):
	print("attempting to load level")
	if unload:
		unload_level()
	var level_resource = load(level_name)
	if level_resource:
		var new_scene = level_resource.instantiate()
		world_2d.add_child(new_scene)
		current_2d_scene = new_scene
		print("level should be loaded")
		
func show_menu(menu: Node2D) -> void:
	hide_all_menus()
	menu.visible = true

func hide_all_menus() -> void:
	for child in gui.get_children():
		if child is Node2D:
			child.visible = false
			
