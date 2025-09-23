extends Control
class_name Card

# Skill levels for the card
var whistle_level: int = 0
var clap_level: int = 0
var dance_level: int = 0
var battle_level: int = 0
var movement_level: int = 0

func set_skill_level(skill: String, level: int):
    match skill:
        "whistle":
            whistle_level = level
        "clap":
            clap_level = level
        "dance":
            dance_level = level
        "battle":
            battle_level = level
        "movement":
            movement_level = level
        _:
            print("Unknown skill: " + skill)

func get_skill_level(skill: String) -> int:
    match skill:
        "whistle":
            return whistle_level
        "clap":
            return clap_level
        "dance":
            return dance_level
        "battle":
            return battle_level
        "movement":
            return movement_level
        _:
            print("Unknown skill: " + skill)
            return -1
