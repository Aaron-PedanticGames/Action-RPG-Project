class_name Dice extends Node # Or whatever base class Dice extends

static func roll_4d6_drop_lowest() -> int: # Add '-> int' here
	var rolls = []
	for _i in range(4):
		rolls.append(randi() % 6 + 1) # Rolls 1-6
	rolls.sort()
	rolls.erase(rolls[0]) # Drop the lowest
	var total_sum = 0
	for roll in rolls:
		total_sum += roll
	return total_sum
