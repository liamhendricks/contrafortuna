extends SaveData
class_name LevelData

@export var level_name : String = ""
@export var readable_name : String = "Test Arena"

var level : Level

func init(_level : Level) -> void:
	level = _level

func to_save() -> Dictionary:
	return {
		"level_name": level_name,
		"readable_name": readable_name
	}

func to_load(data : Dictionary) -> void:
	level_name = data["level_name"]
	readable_name = data["readable_name"]
