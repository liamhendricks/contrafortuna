@tool
extends AnimatableBody3D
class_name Door

@export var save_id : String = ""
@export var door_id : String = ""
@export var locked : bool = false
@export var open : bool = false
@export var open_dir : Vector3i = Vector3i.UP
@export var open_time : float = 1.0
@export var can_close : bool = false

var mesh_instance : MeshInstance3D

func _ready() -> void:
	add_to_group(GameManager.DOOR_GROUP)
	var sc : SaveComponent = SaveComponent.new()
	sc.node_to_save = self
	sc.name = "SaveComponent"
	add_child(sc)
	for child : Node in get_children():
		if child is MeshInstance3D:
			mesh_instance = child
			break

func post_load() -> void:
	if open:
		var endpoint : float = mesh_instance.get_aabb().size.y
		position.y = endpoint

func open_door() -> void:
	if mesh_instance == null || open:
		return

	open = true
	var endpoint : float = mesh_instance.get_aabb().size.y
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(self, "position:y", endpoint, open_time)
	SignalBus.door_opened.emit(self)

func close_door() -> void:
	if mesh_instance == null || !open || !can_close:
		return

	open = false
	var endpoint : float = mesh_instance.get_aabb().size.y
	var tween : Tween = get_tree().create_tween()
	tween.tween_property(self, "position:y", endpoint / 2, open_time)
	SignalBus.door_closed.emit(self)

func _func_godot_build_complete() -> void:
	save_id = "%s_%d_%d_%d" % ["Door", transform.origin.x, transform.origin.y, transform.origin.z]

func _func_godot_apply_properties(properties : Dictionary) -> void:
	for k : String in properties.keys():
		set(k, properties.get(k))

func get_log_info() -> String:
	return "door = %s" % save_id
