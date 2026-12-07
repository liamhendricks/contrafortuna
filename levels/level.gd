extends Node3D
class_name Level

@onready var world_environment : WorldEnvironment = $WorldEnvironment
@onready var sun : DirectionalLight3D = $DirectionalLight3D
@onready var start_location : Node3D = $StartLocation

@export var level_data : LevelData
@export var fgd_map : FuncGodotMap

var player : Character

func _ready() -> void:
	level_data.init(self)

func init(_player : Character) -> void:
	player = _player
	add_child(player)
	on_load()

	SignalBus.level_entered.emit(self)

func on_load() -> void:
	if player.character_data.position == Vector3.ZERO:
		player.movement_component.set_location(start_location.global_position)

func get_log_info() -> String:
	return "level = %s" % level_data.level_name
