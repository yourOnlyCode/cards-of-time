extends EnvironmentObject
class_name Rock

var rock_states = ["Pebble", "Small Rock", "Medium Rock", "Large Rock", "Boulder"]
var current_rock_state_index = 0

func _ready():
    # Initialize base states and set rock state
    ._ready() # Call parent _ready
    update_rock_state()

func update_state():
    # Advance to next rock state if possible
    if current_rock_state_index < rock_states.size() - 1:
        current_rock_state_index += 1
    update_rock_state()
    # Optionally, update base state as well
    .update_state()

func update_rock_state():
    var state_name = rock_states[current_rock_state_index]
    print("Rock state:", state_name)
    # Here you can update visuals, hitbox, etc. based on state_name
