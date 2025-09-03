# goblin.gd
class_name Goblin
extends CharacterBody2D

@export var class_name_str: ClassResource
@onready var bt_player: BTPlayer = $BTPlayer # Add a BTPlayer node in your scene
@onready var health_component: Health = $Health # Assume Health is a child node

var player_in_range: bool = false
var player_target: Node2D = null

# Called by LimboAI to get the current player target
func get_player_target() -> Node2D:
	return player_target

func take_damage():
	# Example for taking damage. LimboAI tasks can check the health state.
	# For instance, a condition task could check if health is below a certain threshold.
	# You could also temporarily stop the BT or transition to a different state
	# if using a Hybrid HSM/BT approach.
	pass

func _on_player_detection_area_body_entered(body: CharacterBody2D) -> void:
	if body.is_in_group("player"):
		player_in_range = true
		player_target = body

func _on_player_detection_area_body_exited(body: CharacterBody2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		player_target = null

# Any other utility functions that LimboAI tasks might need
