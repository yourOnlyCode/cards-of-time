extends CharacterBody2D
class_name PlayerCharacter

enum State { IDLE, RUNNING, BATTLING, TAKING_DAMAGE, WHISTLING, CLAPPING, DANCING }
var state = State.IDLE

var stats = {
	"health": 100,
	"strength": 10,
	"speed": 200,
	"time_sickness": 0
}

func _physics_process(delta):
	match state:
		State.IDLE:
			handle_idle()
		State.RUNNING:
			handle_running(delta)
		State.BATTLING:
			handle_battling()
		State.TAKING_DAMAGE:
			handle_taking_damage()
		State.WHISTLING:
			handle_whistling()
		State.CLAPPING:
			handle_clapping()
		State.DANCING:
			handle_dancing()

func handle_idle():
		# Ignore input if any menu is open
	if Global.game_controller and Global.game_controller.is_gui_open():
		return
	if Input.is_action_pressed("move_up") or Input.is_action_pressed("move_down") or Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state = State.RUNNING
	elif Input.is_action_just_pressed("attack"):
		state = State.BATTLING
	elif Input.is_action_just_pressed("whistle"):
		state = State.WHISTLING
	elif Input.is_action_just_pressed("clap"):
		state = State.CLAPPING
	elif Input.is_action_just_pressed("dance"):
		state = State.DANCING

func handle_running(_delta):
	var direction = Vector2.ZERO
	if Input.is_action_pressed("move_up"):
		direction.y -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	direction = direction.normalized()
	velocity = direction * stats.speed
	move_and_slide()
	if direction == Vector2.ZERO:
		state = State.IDLE
	elif Input.is_action_just_pressed("battle"):
		state = State.BATTLING
	elif Input.is_action_just_pressed("whistle"):
		state = State.WHISTLING
	elif Input.is_action_just_pressed("clap"):
		state = State.CLAPPING
	elif Input.is_action_just_pressed("dance"):
		state = State.DANCING

func handle_battling():
	# Play battle animation, deal damage, etc.
	# After battling, return to idle
	state = State.IDLE

func handle_taking_damage():
	# Play damage animation, reduce health, etc.
	# After damage, return to idle
	state = State.IDLE

func handle_whistling():
	# Play whistling animation/sound
	state = State.IDLE

func handle_clapping():
	# Play clapping animation/sound
	state = State.IDLE

func handle_dancing():
	# Play dancing animation/sound
	state = State.IDLE

func take_damage():
	state = State.TAKING_DAMAGE

# Tree event - Use this logic for aging. Probably move all aging functions to another script.
#signal move_tree_signal(offset: Vector2)
#
#func _input(event):
	#if event.is_action_pressed("move_tree"):
		#move_tree_signal.emit(Vector2(10, 0))
		#print("TREE MOVED")
		
