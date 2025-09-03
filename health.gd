# health.gd
class_name Other_Health
extends Node

@export var max_health: float = 100.0
@export var current_health: float = 100.0

signal died
signal health_changed(new_health)

func take_damage(amount: float, knockback: Vector2) -> void:
	current_health -= amount
	current_health = max(0, current_health)
	health_changed.emit(current_health)
	if current_health <= 0:
		died.emit()
