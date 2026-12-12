extends Node
class_name SaveComponent

const EXPORT_FLAGS : int = PROPERTY_USAGE_SCRIPT_VARIABLE | PROPERTY_USAGE_DEFAULT
const NOT_FOUND : String = "NOT_FOUND"
const SAVE_ID_KEY : String = "save_id"

@export var node_to_save : Node

var property_list : Array[String]

func _ready() -> void:
	add_to_group(GameManager.SAVE_GROUP)
	if node_to_save != null:
		node_to_save.tree_exited.connect(_on_save_node_exited)
		get_props_to_save()

func get_props_to_save() -> void:
	var save_script : Script = node_to_save.get_script()
	var plist : Array[Dictionary] = save_script.get_script_property_list()
	for info : Dictionary in plist:
		var usage : int = info["usage"]
		var iname : String = info["name"]
		if (usage & EXPORT_FLAGS) == EXPORT_FLAGS:
			property_list.append(iname)

func get_save_id() -> String:
	if node_to_save.get(SAVE_ID_KEY) != "":
		return node_to_save.get(SAVE_ID_KEY)

	return NOT_FOUND

func delete() -> void:
	node_to_save.queue_free()

func to_save() -> Dictionary:
	var saved : Dictionary = {}
	for n : String in property_list:
		var prop : Variant = node_to_save.get(n)
		if prop is SaveData:
			var obj : SaveData = prop
			saved[n] = obj.to_save()
		else:
			saved[n] = prop

	return saved

func to_load(data : Dictionary) -> void:
	for n : String in property_list:
		if n not in data:
			continue

		var prop : Variant = node_to_save.get(n)
		if prop is SaveData:
			var obj : SaveData = prop
			var d : Dictionary = data[n]
			obj.to_load(d)
			node_to_save.set(n, obj)
		else:
			node_to_save.set(n, data[n])

	if node_to_save.has_method("post_load"):
		node_to_save.call("post_load")

func _on_save_node_exited() -> void:
	if Engine.is_editor_hint():
		return

	if !GameManager.current_level.is_inside_tree():
		return

	GameManager.current_level.level_data.write_saveable_node_data(self)
