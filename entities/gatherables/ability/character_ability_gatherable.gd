@tool
extends Gatherable
class_name CharacterAbilityGatherable

@export var character_data : CharacterData

func _func_godot_apply_properties(properties : Dictionary) -> void:
	super(properties)
	character_data.total_jumps += properties.get("total_jumps", character_data.total_jumps)
	character_data.total_bursts += properties.get("total_bursts", character_data.total_bursts)
	character_data.total_shields += properties.get("total_shields", character_data.total_shields)
	character_data.speed += properties.get("speed", character_data.speed)

func _on_body_entered(body : Node3D) -> void:
	SignalBus.ability_collected.emit(character_data)
	super(body)
