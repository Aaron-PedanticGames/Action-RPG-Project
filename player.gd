class_name Player extends CharacterBody2D

var SPEED = 200.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var state_machine: StateMachine = $StateMachine
@onready var debug_label: Label = $DebugCanvas/DebugLabel
@onready var display_canvas: VBoxContainer = $DisplayCanvas/VBoxContainer

@export var class_name_str: ClassResource # Changed variable name to avoid conflict

enum FacingDirection { UP, DOWN, LEFT, RIGHT }
var _facing_direction: FacingDirection = FacingDirection.DOWN

func _ready() -> void:
	if class_name_str:
		SPEED *= class_name_str.speed_mod
	else:
		push_warning("Player class resource is not set!")

func _physics_process(_delta: float) -> void:
	if state_machine:
		state_machine.on_physics_process(_delta)
		
	update_debug_display()

func get_movement_input() -> Vector2:
	return Input.get_vector("Move-Left", "Move-Right", "Move-Up", "Move-Down")

func update_facing_direction(input: Vector2) -> void:
	if not input.is_zero_approx():
		if abs(input.x) > abs(input.y):
			if input.x > 0: _facing_direction = FacingDirection.RIGHT
			else: _facing_direction = FacingDirection.LEFT
		else:
			if input.y > 0: _facing_direction = FacingDirection.DOWN
			else: _facing_direction = FacingDirection.UP

func get_Roll_direction() -> Vector2:
	var input_vector = get_movement_input()
	return input_vector.normalized() if not input_vector.is_zero_approx() else get_facing_vector()

func get_facing_vector() -> Vector2:
	match _facing_direction:
		FacingDirection.UP: return Vector2.UP
		FacingDirection.DOWN: return Vector2.DOWN
		FacingDirection.LEFT: return Vector2.LEFT
		FacingDirection.RIGHT: return Vector2.RIGHT
	return Vector2.DOWN

func play_animation(animation_name: String) -> void:
	if not animated_sprite:
		print("ERROR: animated_sprite is null!")
		return

	var dir_name = ""
	match _facing_direction:
		FacingDirection.UP: dir_name = "_Up"
		FacingDirection.DOWN: dir_name = "_Down"
		FacingDirection.LEFT: dir_name = "_Left"
		FacingDirection.RIGHT: dir_name = "_Right"
	animated_sprite.play(animation_name + dir_name)

# Example function to be called by enemies or obstacles
func take_damage():
	state_machine.change_state(state_machine.get_node("HurtState"))

func update_debug_display() -> void:
	var debug_text = ""
	
	# Get the player's global position
	var player_pos = global_position
	debug_text += "Position: (%.2f, %.2f)\n" % [player_pos.x, player_pos.y]
	
	# Show movement input
	var input_vector = get_movement_input()
	debug_text += "Movement: %s\n" % input_vector
	
	# Show facing direction as a string
	debug_text += "Facing: %s\n" % FacingDirection.keys()[_facing_direction]
	
	if class_name_str:
		debug_text += "Class: %s\n" % class_name_str.class_name_str
		
		# Display the D&D style stats
		debug_text += "STR: %d (mod: %d)\n" % [class_name_str.strength, class_name_str.get_strength_modifier()]
		debug_text += "DEX: %d (mod: %d)\n" % [class_name_str.dexterity, class_name_str.get_dexterity_modifier()]
		debug_text += "CON: %d (mod: %d)\n" % [class_name_str.constitution, class_name_str.get_constitution_modifier()]
		debug_text += "INT: %d (mod: %d)\n" % [class_name_str.intelligence, class_name_str.get_intelligence_modifier()]
		debug_text += "WIS: %d (mod: %d)\n" % [class_name_str.wisdom, class_name_str.get_wisdom_modifier()]
		debug_text += "CHA: %d (mod: %d)\n" % [class_name_str.charisma, class_name_str.get_charisma_modifier()]
		
		debug_text += "Attack DMG: %d\n" % class_name_str.attack_damage
		debug_text += "Defense: %d\n" % class_name_str.defense
		debug_text += "Level: %d\n" % class_name_str.base_level

	# Check if attack is pressed
	if Input.is_action_just_pressed("Attack"):
		debug_text += "Attack: Just Pressed\n"
	elif Input.is_action_pressed("Attack"):
		debug_text += "Attack: Pressed\n"
		
	# Check if Roll is pressed
	if Input.is_action_just_pressed("Roll"):
		debug_text += "Roll: Just Pressed\n"
	elif Input.is_action_pressed("Roll"):
		debug_text += "Roll: Pressed\n"
		
	# Show current state
	if state_machine and state_machine.current_state:
		debug_text += "State: %s\n" % state_machine.current_state.name
	else:
		debug_text += "State: No State\n"
	
	debug_label.text = debug_text

func gain_xp(amount: float) -> void:
	if class_name_str:
		class_name_str.experience += amount
		if class_name_str.experience >= class_name_str.experience_to_level:
			level_up()

func level_up() -> void:
	if class_name_str:
		class_name_str.base_level += 1
		class_name_str.experience -= class_name_str.experience_to_level
		class_name_str.experience_to_level *= 1.5
		class_name_str.max_health += 10
		class_name_str.current_health = class_name_str.max_health
		class_name_str.attack_damage += 2
		
		print("Leveled up to level ", class_name_str.base_level)
