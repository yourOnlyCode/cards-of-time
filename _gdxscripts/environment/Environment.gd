extends Area2D
class_name EnvironmentObject

var states = []
var current_time_index = 0

# Shared states for all environment objects
var env_states = ["State1", "State2", "State3", "State4", "State5"]
var current_env_state_index = 0

func _ready():
    states.append({
        "position": position,
        "hitbox": $CollisionShape2D.shape.duplicate(),
        "env_state": env_states[current_env_state_index]
    })
    update_state()

func save_state():
    var state = {
        "position": position,
        "hitbox": $CollisionShape2D.shape.duplicate(),
        "env_state": env_states[current_env_state_index]
    }
    states.append(state)
    current_time_index = len(states) - 1

func go_forward_in_time():
    if current_time_index < len(states) - 1:
        current_time_index += 1
        update_state()

func go_backward_in_time():
    if current_time_index > 0:
        current_time_index -= 1
        update_state()

func go_to_base_state():
    current_time_index = 0
    current_env_state_index = 0
    update_state()

func update_state():
    var state = states[current_time_index]
    position = state["position"]
    $CollisionShape2D.shape = state["hitbox"].duplicate()
    current_env_state_index = env_states.find(state["env_state"])
    print("Environment state:", env_states[current_env_state_index])

func next_env_state():
    if current_env_state_index < env_states.size() - 1:
        current_env_state_index += 1
        update_env_state()

func prev_env_state():
    if current_env_state_index > 0:
        current_env_state_index -= 1
        update_env_state()

func update_env_state():
    print("Environment state:", env_states[current_env_state_index])
    # Optionally update visuals/hitbox here

func on_environment_changed():
    save_state()