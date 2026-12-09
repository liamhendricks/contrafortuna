extends SaveData
class_name GatherableData

@export var value : int = 1
@export var gatherable_name : String = ""

func to_save() -> Dictionary:
	return {
		"value": value,
		"gatherable_name": gatherable_name
	}

func to_load(data : Dictionary) -> void:
	gatherable_name = data["gatherable_name"]
	value = data["value"]

func get_log_info() -> String:
	return "gatherable = %s, value = %s" % [gatherable_name, value]
