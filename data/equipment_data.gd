extends SaveData
class_name EquipmentData

@export var equipment_name : String = ""
@export var equipment_scene_path : String = ""

func to_save() -> Dictionary:
	return {
		"equipment_name": equipment_name,
		"equipment_scene_path": equipment_scene_path
	}

func to_load(data : Dictionary) -> void:
	equipment_name = data["equipment_name"]
	equipment_scene_path = data["equipment_scene_path"]
