@tool
extends WorldEntity
class_name LevelPortal

@export var level_name : String = ""

func get_log_info() -> String:
	return "level = %s" % level_name

func _on_portal_entered(_body: Node3D) -> void:
	GameManager.swap_level(level_name)
