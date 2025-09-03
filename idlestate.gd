class_name IdleState extends State

func enter() -> void:
	_owner.velocity = Vector2.ZERO
	# Use the current facing direction to play the correct idle animation
	_owner.play_animation("Idle") 

func on_physics_process(_delta: float) -> State:
	var input_vector = _owner.get_movement_input() # Get input inside the state

	if not input_vector.is_zero_approx():
		# Before transitioning, update the facing direction one last time
		# to ensure the first frame of the run animation is correct
		_owner.update_facing_direction(input_vector)
		return _owner.state_machine.get_node("MovingState")
	return null

func handle_input(event: InputEvent) -> State:
	# Use the Input singleton, not the raw event, for action checks
	if Input.is_action_just_pressed("Attack"):
		return _owner.state_machine.get_node("AttackState")
	if Input.is_action_just_pressed("Roll"):
		return _owner.state_machine.get_node("RollState")
	return null
