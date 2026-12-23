@tool
extends WorldEntity
class_name LevelPortal

@export var level_name : String = ""

func _on_area_entered(_area: Area3D) -> void:
	GameManager.swap_level(level_name)

func get_log_info() -> String:
	return "level = %s" % level_name
