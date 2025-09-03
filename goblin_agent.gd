# goblin_agent.gd
class_name GoblinAgent
extends CharacterBody2D

var SPEED: float = 100.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var _facing_direction: int = 2 # DOWN by default

func _ready() -> void:
	# Any necessary setup
	pass

func chase_target(target: Vector2) -> void:
	var direction = (target - global_position).normalized()
	velocity = direction * SPEED
	update_facing_direction(direction)
	move_and_slide()

func update_facing_direction(input: Vector2) -> void:
	if not input.is_zero_approx():
		if abs(input.x) > abs(input.y):
			if input.x > 0: _facing_direction = 3 # RIGHT
			else: _facing_direction = 2 # LEFT
		else:
			if input.y > 0: _facing_direction = 1 # DOWN
			else: _facing_direction = 0 # UP
	play_animation("Run")

func play_animation(animation_name: String) -> void:
	# Your animation logic, similar to the original script
	# ...
	var dir_name = ""
	match _facing_direction:
		0: dir_name = "_Up"
		1: dir_name = "_Down"
		2: dir_name = "_Left"
		3: dir_name = "_Right"
	animated_sprite.play(animation_name + dir_name)
