extends Resource
class_name SaveGame

const SAVE_GAME_BASE : String = "user://%s.save"

@export var save_name : String
@export var player_data : CharacterData
@export var level_data : Dictionary[String, LevelData]
@export var current_level_key : String
@export var version : int = 0

func load_game() -> void:
	var save_path : String = get_save_path(save_name)
	if not FileAccess.file_exists(save_path):
		return

	var data : Dictionary
	var save_file : FileAccess = FileAccess.open(save_path, FileAccess.READ)
	while save_file.get_position() < save_file.get_length():
		var json_string : String = save_file.get_line()
		var json : JSON = JSON.new()

		var parse_result : Error = json.parse(json_string)
		if not parse_result == OK || json.data == null:
			continue

		var parsed_json : Dictionary = json.data
		data.merge(parsed_json, true)

	version = data["version"]
	current_level_key = data["current_level_key"]
	var pd : Dictionary = data["player_data"]
	player_data = CharacterData.new()
	player_data.to_load(pd)
	level_data.clear()
	var ld : Array = data["level_data"]
	for sld : Dictionary in ld:
		var new_level_data : LevelData = LevelData.new()
		new_level_data.to_load(sld)
		level_data[new_level_data.level_name] = new_level_data

func save_game() -> void:
	var save_file : FileAccess = FileAccess.open(get_save_path(save_name), FileAccess.WRITE)
	var data : Dictionary

	data["save_name"] = save_name
	data["current_level_key"] = current_level_key
	data["player_data"] =  player_data.to_save()
	version += 1
	data["version"] = version

	var saved_level_data : Array[Dictionary]
	for l_name : String in level_data.keys():
		var ld : LevelData = level_data[l_name]
		saved_level_data.append(ld.to_save())

	data["level_data"] = saved_level_data

	for k : String in data.keys():
		var json_string : String = JSON.stringify({k:data[k]})
		save_file.store_line(json_string)

func get_save_path(_key : String) -> String:
	return SAVE_GAME_BASE % _key
