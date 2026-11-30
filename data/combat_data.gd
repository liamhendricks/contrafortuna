extends SaveData
class_name CombatData

@export var health : int = 1
@export var damage : int = 1

func to_save() -> Dictionary:
	return {
		"health": health,
		"damage": damage,
	}

func to_load(data : Dictionary) -> void:
	health = data["health"]
	damage = data["damage"]
