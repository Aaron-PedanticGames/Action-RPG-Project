class_name RollState extends State

@export var roll_speed: float = 400.0
@export var roll_duration: float = 0.5
var roll_timer: float = 0.0
var roll_direction: Vector2

func enter() -> void:
	roll_timer = roll_duration
	roll_direction = _owner.get_Roll_direction()
	_owner.play_animation("Roll")

func on_physics_process(_delta: float) -> State:
	roll_timer -= _delta
	if roll_timer <= 0:
		var input_vector = _owner.get_movement_input()
		if not input_vector.is_zero_approx():
			return _owner.state_machine.get_node("MovingState")
		else:
			return _owner.state_machine.get_node("IdleState")

	_owner.velocity = roll_direction * roll_speed
	_owner.move_and_slide()
	return null

func handle_input(event: InputEvent) -> State:
	return null # Ignore input during roll
