extends EnvironmentObject
class_name NPC

var npc_ages = ["Child", "Teen", "Adult", "Elder", "Dead"]
var current_age_index = 0
var death_age_index = 3 # Default: dies at 'Elder' (index 3)
var is_dead = false

func _ready():
    ._ready() # Call parent _ready
    update_npc_state()

func update_state():
    # Check if NPC should be dead based on age
    if current_age_index >= death_age_index:
        is_dead = true
        current_age_index = npc_ages.size() - 1 # Set to 'Dead'
    else:
        is_dead = false
        # Advance to next age if not dead
        if current_age_index < death_age_index:
            current_age_index += 1
    update_npc_state()
    .update_state()

func update_npc_state():
    var state_name = npc_ages[current_age_index]
    print("NPC state:", state_name)
    # Update visuals, hitbox, etc. based on state_name

func set_dead(value: bool):
    is_dead = value
    if is_dead:
        current_age_index = npc_ages.size() - 1
        update_npc_state()

func set_death_age(age_index: int):
    death_age_index = age_index
    update_state()
