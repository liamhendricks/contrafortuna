extends Node3D
class_name Level

@onready var world_environment : WorldEnvironment = $WorldEnvironment
@onready var sun : DirectionalLight3D = $DirectionalLight3D
@onready var start_location : Node3D = $StartLocation
@onready var falling_death_area : Area3D = $FallingDeathArea
@onready var map : FuncGodotMap = $FuncGodotMap

@export var level_data : LevelData

var player : Character

func _ready() -> void:
	pass

func init(_player : Character) -> void:
	player = _player
	add_child(player)
	set_level_state()

	SignalBus.level_entered.emit(self)

# saveable world entities are all loaded on start and then deleted based on save
func set_level_state() -> void:
	if player.character_data.position == Vector3.ZERO:
		player.movement_component.set_location(start_location.global_position)
		player.movement_component.face_dir_immediate(start_location.basis.z)
		player.camera_component.set_camera_dir(-start_location.basis.z)

	var saveable : Array[Node] = get_tree().get_nodes_in_group(GameManager.SAVE_GROUP)
	for n : Node in saveable:
		if n is not SaveComponent:
			continue

		var sc : SaveComponent = n
		var id : String = sc.get_save_id()
		if id not in level_data.saveable_node_data:
			continue

		var scdata : Dictionary = level_data.saveable_node_data[id]
		sc.to_load(scdata)
		if "enabled" in scdata && !scdata["enabled"]:
			sc.delete()

func get_log_info() -> String:
	return "level = %s" % level_data.level_name
