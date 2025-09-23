extends NPC
class_name Enemy

func _ready():
    ._ready()
    print("Enemy ready!")

func update_state():
    .update_state()
    # Add enemy-specific state logic here
