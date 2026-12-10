extends SaveData
class_name CombatData

@export var health : int = 1
@export var max_health : int = 1
@export var damage : int = 1

func to_save() -> Dictionary:
	return {
		"health": health,
		"max_health": max_health,
		"damage": damage,
	}

func to_load(data : Dictionary) -> void:
	health = data["health"]
	max_health = data["max_health"]
	damage = data["damage"]
