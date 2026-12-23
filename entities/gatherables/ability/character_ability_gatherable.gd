@tool
extends Gatherable
class_name CharacterAbilityGatherable

@export var character_data : CharacterData
@export var equipment_data : EquipmentData

func _ready() -> void:
	pass

func post_load() -> void:
	pass

func _func_godot_apply_properties(properties : Dictionary) -> void:
	super(properties)
	character_data.total_jumps += properties.get("total_jumps", character_data.total_jumps)
	character_data.total_bursts += properties.get("total_bursts", character_data.total_bursts)
	character_data.total_shields += properties.get("total_shields", character_data.total_shields)
	character_data.speed += properties.get("speed", character_data.speed)
	character_data.message_info = properties.get("message_info", "a new ability")
	var en : String = properties.get("equipment_name", "")
	var esp : String = properties.get("equipment_scene_path", "")
	if en != "" && esp != "":
		equipment_data.equipment_scene_path = esp
		equipment_data.equipment_name = en
	else:
		equipment_data = null

func _on_body_entered(body : Node3D) -> void:
	if equipment_data != null && equipment_data.equipment_name != "":
		character_data.available_equipment.clear()
		character_data.available_equipment.append(equipment_data)
		SignalBus.equipment_collected.emit(equipment_data)
	else:
		SignalBus.ability_collected.emit(character_data)

	super(body)
