extends SaveData
class_name LevelData

@export var level_name : String = ""
@export var readable_name : String = "Test Arena"
@export var saveable_node_data : Dictionary = {}

func write_saveable_node_data(sc : SaveComponent) -> void:
	saveable_node_data[sc.get_save_id()] = sc.to_save()

func to_save() -> Dictionary:
	var saveable : Array[Node] = GameManager.get_tree().get_nodes_in_group(GameManager.SAVE_GROUP)
	for n : Node in saveable:
		if n is not SaveComponent:
			continue

		var sc : SaveComponent = n
		write_saveable_node_data(sc)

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
