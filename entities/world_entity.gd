@tool
extends Marker3D
class_name WorldEntity

@export var save_id : String = ""
@export var enabled : bool = true

func post_load() -> void:
	pass

func _func_godot_apply_properties(properties : Dictionary) -> void:
	for k : String in properties.keys():
		set(k, properties.get(k))

func _func_godot_build_complete() -> void:
	save_id = "%s_%d_%d_%d" % ["WorldEntity", transform.origin.x, transform.origin.y, transform.origin.z]

func get_log_info() -> String:
	return "WorldEntity save_id = %s" % save_id
