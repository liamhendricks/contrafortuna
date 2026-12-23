extends SaveData
class_name EquipmentData

@export var equipment_name : String = ""
@export var equipment_scene_path : String = ""
@export var message_info : String = ""

func to_save() -> Dictionary:
	return {
		"equipment_name": equipment_name,
		"equipment_scene_path": equipment_scene_path,
		"message_info": message_info,
	}

func to_load(data : Dictionary) -> void:
	equipment_name = data["equipment_name"]
	equipment_scene_path = data["equipment_scene_path"]
	message_info = data["message_info"]

func get_message_info() -> String:
	return "equipment unlocked: %s - %s" % [equipment_name, message_info]
