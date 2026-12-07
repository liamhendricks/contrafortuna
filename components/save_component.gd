@tool
extends Node
class_name SaveComponent

const EXPORT_FLAGS : int = PROPERTY_USAGE_SCRIPT_VARIABLE | PROPERTY_USAGE_DEFAULT
const NOT_FOUND : String = "NOT_FOUND"
const SAVE_GROUP : String = "to_save"
const SAVE_ID_KEY : String = &"save_id"

@export var node_to_save : Node

var property_list : Array[String]

func _notification(what: int) -> void:
	if what != NOTIFICATION_EDITOR_PRE_SAVE or not Engine.is_editor_hint():
		return

	var edited_root : Node = EditorInterface.get_edited_scene_root()
	if node_to_save == null or edited_root == null or node_to_save.owner != edited_root:
		return

	if not node_to_save.has_meta(SAVE_ID_KEY):
		node_to_save.set_meta(SAVE_ID_KEY, Crypto.new().generate_random_bytes(16).hex_encode())

func _ready() -> void:
	add_to_group(SAVE_GROUP)
	if node_to_save != null:
		_get_props_to_save()

func _get_props_to_save() -> void:
	var save_script : Script = node_to_save.get_script()
	var plist : Array[Dictionary] = save_script.get_script_property_list()
	for info : Dictionary in plist:
		var usage : int = info["usage"]
		var iname : String = info["name"]
		if (usage & EXPORT_FLAGS) == EXPORT_FLAGS:
			property_list.append(iname)

func get_save_id() -> String:
	return str(node_to_save.get_meta("save_id", NOT_FOUND))

func to_save() -> Dictionary:
	var saved : Dictionary = {}
	for n : String in property_list:
		saved[n] = node_to_save.get(n)

	return saved

func to_load(data : Dictionary) -> void:
	for n : String in property_list:
		if n not in data:
			continue

		node_to_save.set(n, data[n])
