class_name StateMachine extends Node

@export var starting_state: State
var current_state: State

func _ready() -> void:
	for child in get_children():
		if child is State:
			child._owner = get_parent()
	
	if starting_state:
		change_state(starting_state)

func change_state(new_state: State) -> void:
	if current_state:
		current_state.exit()
	
	current_state = new_state
	if current_state:
		current_state.enter()

func on_physics_process(_delta: float) -> void:
	if current_state:
		var next_state = current_state.on_physics_process(_delta)
		if next_state:
			change_state(next_state)

func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		var next_state = current_state.handle_input(event)
		if next_state:
			change_state(next_state)
