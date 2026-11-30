extends SaveData
class_name LevelData

@export var level_name : String = ""

func to_save() -> Dictionary:
	return {
		"level_name": level_name
	}

func to_load(data : Dictionary) -> void:
	level_name = data["level_name"]
