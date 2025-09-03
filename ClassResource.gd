class_name ClassResource extends Resource

@export var class_name_str: String = "Base Class"
@export var description: String = "A standard adventurer."
@export var base_level: int = 1
@export var experience: float = 0.0
@export var experience_to_level: float = 100.0

var strength: int
var dexterity: int
var constitution: int
var intelligence: int
var wisdom: int
var charisma: int


var max_health: float
var current_health: float
var attack_damage: float
var defense: float
var speed_mod: float = 1.0

func _init() -> void:
	if not Engine.is_editor_hint():
		# Generate core stats
		strength = Dice.roll_4d6_drop_lowest()
		dexterity = Dice.roll_4d6_drop_lowest()
		constitution = Dice.roll_4d6_drop_lowest()
		intelligence = Dice.roll_4d6_drop_lowest()
		wisdom = Dice.roll_4d6_drop_lowest()
		charisma = Dice.roll_4d6_drop_lowest()
		
		# Print generated core stats
		print("--- ClassResource Initialization ---")
		print("Generated Strength: ", strength)
		print("Generated Dexterity: ", dexterity)
		print("Generated Constitution: ", constitution)
		print("Generated Intelligence: ", intelligence)
		print("Generated Wisdom: ", wisdom)
		print("Generated Charisma: ", charisma)
		
		# Calculate derived stats
		max_health = 6.0 + float(get_constitution_modifier())
		current_health = max_health
		attack_damage = float(get_strength_modifier() + 2)
		defense = float(get_dexterity_modifier() + 1)
		
		# Print calculated derived stats
		print("Calculated Max Health: ", max_health)
		print("Calculated Attack Damage: ", attack_damage)
		print("Calculated Defense: ", defense)
		print("------------------------------------")

# ... other functions

func get_strength_modifier() -> int:
	return int(floor(float(strength - 10) / 2.0))

func get_dexterity_modifier() -> int:
	return int(floor(float(dexterity - 10) / 2.0))

func get_constitution_modifier() -> int:
	return int(floor(float(constitution - 10) / 2.0))

func get_intelligence_modifier() -> int:
	return int(floor(float(intelligence - 10) / 2.0))

func get_wisdom_modifier() -> int:
	return int(floor(float(wisdom - 10) / 2.0))

func get_charisma_modifier() -> int:
	return int(floor(float(charisma - 10) / 2.0))

# You can add functions to get the modified stats like so:
func get_melee_attack_damage() -> float:
	return attack_damage + get_strength_modifier()
	# Example in your character script (assuming your singleton is named "DebugOverlay")
