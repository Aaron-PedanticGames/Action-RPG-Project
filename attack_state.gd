class_name AttackState extends State

func enter() -> void:
	_owner.velocity = Vector2.ZERO # Stop movement immediately
	_owner.play_animation("Attack")
	_owner.animated_sprite.connect("animation_finished", _on_animation_finished, CONNECT_ONE_SHOT)

func _on_animation_finished() -> void:
	var input_vector = _owner.get_movement_input()
	if not input_vector.is_zero_approx():
		_owner.state_machine.change_state(_owner.state_machine.get_node("MovingState"))
	else:
		_owner.state_machine.change_state(_owner.state_machine.get_node("IdleState"))

func on_physics_process(_delta: float) -> State:
	# Ensure velocity remains zero throughout the attack
	_owner.velocity = Vector2.ZERO 
	_owner.move_and_slide()
	return null

func handle_input(event: InputEvent) -> State:
	# Ignore all input during the attack by returning null.
	return null
