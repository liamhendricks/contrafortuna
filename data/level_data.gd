extends SaveData
class_name LevelData

@export var level_name : String = ""
@export var readable_name : String = "Test Arena"
@export var saveable_node_data : Dictionary = {}

var level : Level

func init(_level : Level) -> void:
	level = _level

func to_save() -> Dictionary:
	var saveable : Array[Node] = level.get_tree().get_nodes_in_group("to_save")
	for n : Node in saveable:
		if n is not SaveComponent:
			continue

		var sc : SaveComponent = n
		saveable_node_data[sc.name] = sc.to_save()

	return {
		"level_name": level_name,
		"readable_name": readable_name,
		"saveable_node_data": saveable_node_data
	}

func to_load(data : Dictionary) -> void:
	saveable_node_data.clear()
	saveable_node_data = data["saveable_node_data"]
	level_name = data["level_name"]
	readable_name = data["readable_name"]
