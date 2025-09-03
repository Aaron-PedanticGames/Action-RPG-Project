extends Node

func _ready() -> void:
	randomize() # Seeds the random number generator
	
	# Instance your level scene here
	var level_scene = load("res://level1.tscn").instantiate()
	add_child(level_scene)
