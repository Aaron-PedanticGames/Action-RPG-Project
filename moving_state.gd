class_name MovingState extends State

func enter() -> void:
	# `play_animation` is now handled in on_physics_process
	pass 

func on_physics_process(_delta: float) -> State:
	var input_vector = _owner.get_movement_input()
	if input_vector.is_zero_approx():
		return _owner.state_machine.get_node("DecelerateState")
	
	_owner.update_facing_direction(input_vector)
	_owner.velocity = input_vector * _owner.SPEED
	_owner.move_and_slide()
	_owner.play_animation("Run") 
	
	return null

func handle_input(event: InputEvent) -> State:
	if Input.is_action_just_pressed("Attack"):
		return _owner.state_machine.get_node("AttackState") # Transition directly to AttackState
	if Input.is_action_just_pressed("Roll"):
		return _owner.state_machine.get_node("RollState")
	return null
