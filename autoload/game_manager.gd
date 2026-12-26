extends Node

const PLAYER_SCENE : String = "res://entities/player/player.tscn"
const SAVE_GROUP : String = "to_save"
const DOOR_GROUP : String = "doors"
const GENERIC_ENTITY_GROUP : String = "entities"
const CUSTOM_SCRIPT_GROUP : String = "custom_script"

var save_game : SaveGame = SaveGame.new()
var current_level : Level
var player : Character
var rng : RandomNumberGenerator

var level_map : Dictionary[String, String] = {
	"test_arena": "res://levels/test_arena.tscn",
	"tutorial": "res://levels/tutorial_level.tscn",
	"research-campus": "res://levels/research_campus.tscn"
}

func _ready() -> void:
	SignalBus.character_died.connect(_on_character_death)
	rng = RandomNumberGenerator.new()
	rng.seed = randi_range(100000000000, 999999999999)

	#get_viewport().debug_draw = Viewport.DEBUG_DRAW_WIREFRAME

func pause_game(pause : bool) -> void:
	get_tree().paused = pause
	if pause:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func write_save_game() -> void:
	save_game.save_game()

func load_save_game(save_name : String, level_key : String) -> void:
	if level_key not in level_map:
		return

	save_game.save_name = save_name
	save_game.load_game()
	if save_game.current_level_key == "":
		save_game.current_level_key = level_key
	if save_game.save_name == "quicksave" && save_game.version == 0:
		save_game.player_data = load("res://data/resources/player_full_character_data.tres")
	elif save_game.version == 0:
		save_game.player_data = load("res://data/resources/player_character_data.tres")

	_load_current_level()

func load_current_level() -> void:
	save_game.load_game()
	_load_current_level()

func swap_level(level_key : String) -> void:
	save_game.current_level_key = level_key
	save_game.player_data.position = Vector3.ZERO
	save_game.player_data.set_position = false
	write_save_game()
	call_deferred("_load_current_level")

func _load_current_level() -> void:
	var level : PackedScene = load(level_map[save_game.current_level_key])
	var res : Error = get_tree().change_scene_to_packed(level)
	if res != OK:
		return

	await get_tree().scene_changed

	var player_scene : PackedScene = load(PLAYER_SCENE)
	player = player_scene.instantiate()
	player.character_data = save_game.player_data
	call_deferred("_finish_loading")

func _finish_loading() -> void:
	current_level = get_tree().get_current_scene() as Level
	save_game.current_level_key = current_level.level_data.level_name
	if current_level.level_data.level_name not in save_game.level_data.keys():
		save_game.level_data[current_level.level_data.level_name] = current_level.level_data
		save_game.save_game()
	else:
		current_level.level_data = save_game.level_data[save_game.current_level_key]

	current_level.init(player)
	save_game.player_data.set_position = true

func _on_character_death(character : Character) -> void:
	if character.get_rid().get_id() == player.get_rid().get_id():
		#game over
		print("DEAD")
		pass

func get_nodes_in_group(group_name : String) -> Array[Node]:
	return get_tree().get_nodes_in_group(group_name)

func v_to_dict(v : Vector3) -> Dictionary:
	return {
		"x": v.x,
		"y": v.y,
		"z": v.z,
	}

func dict_to_v(data : Dictionary) -> Vector3:
	var x : float = data["x"]
	var y : float = data["y"]
	var z : float = data["z"]
	return Vector3(x, y, z)
