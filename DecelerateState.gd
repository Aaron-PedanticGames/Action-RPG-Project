class_name DecelerateState extends State

@export var deceleration_rate: float = 800.0

func enter() -> void:
	_owner.play_animation("Idle")

func on_physics_process(_delta: float) -> State:
	var input_vector = _owner.get_movement_input() # Get input inside the state

	# Always check for new movement first, to override deceleration.
	if not input_vector.is_zero_approx():
		return _owner.state_machine.get_node("MovingState")

	if _owner.velocity.length() > 0:
		_owner.velocity = _owner.velocity.move_toward(Vector2.ZERO, deceleration_rate * _delta)
		_owner.move_and_slide()
		return null
	else:
		return _owner.state_machine.get_node("IdleState")

func handle_input(event: InputEvent) -> State:
	# Only handle instant actions here.
	if Input.is_action_just_pressed("Attack"):
		return _owner.state_machine.get_node("AttackState")
	
	# No other transitions from this function.
	return null
