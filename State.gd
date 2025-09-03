# State.gd
class_name State extends Node

# The owner is the character (Player) or other object that this state controls.
# It is set by the StateMachine when the state is initialized.
@export var _owner: CharacterBody2D

# Optional: called when entering a state.
func enter() -> void:
	pass

# Optional: called when exiting a state.
func exit() -> void:
	pass

# Called by the StateMachine on each physics frame.
# Should return a State if a transition is needed, otherwise null.
func on_physics_process(_delta: float) -> State:
	return null

# Called by the StateMachine on each unhandled input event.
# Should return a State if a transition is needed, otherwise null.
func handle_input(event: InputEvent) -> State:
	return null
