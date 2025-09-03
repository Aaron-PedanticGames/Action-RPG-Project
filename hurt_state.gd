class_name HurtState extends State

@export var stun_duration: float = 0.5
var stun_timer: float = 0.0

func enter() -> void:
	stun_timer = stun_duration
	_owner.velocity = Vector2.ZERO
	_owner.play_animation("Hurt")
	# Optional: add a knockback effect here, such as setting _owner.velocity to a specific value.

func on_physics_process(_delta: float) -> State:
	stun_timer -= _delta
	if stun_timer <= 0:
		return _owner.state_machine.get_node("IdleState")

	_owner.move_and_slide()
	return null

func handle_input(event: InputEvent) -> State:
	# Ignore input while hurt
	return null
