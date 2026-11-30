extends Node3D
class_name Level

@onready var world_environment : WorldEnvironment = $WorldEnvironment
@onready var sun : DirectionalLight3D = $DirectionalLight3D

@export var level_data : LevelData
@export var level_name : String = "test_arena"
@export var readable_name : String = "Test Arena"

var player : Character

func init(_player : Character) -> void:
	player = _player
	add_child(player)
