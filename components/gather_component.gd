extends Node
class_name GatherComponent

@export var character : Character

func _ready() -> void:
	SignalBus.gatherable_collected.connect(_on_gatherable_collected)
	SignalBus.ability_collected.connect(_on_ability_collected)

func _on_gatherable_collected(gatherable : Gatherable) -> void:
	character.character_data.add_gatherable_value(gatherable.gatherable_data)

func _on_ability_collected(data : CharacterData) -> void:
	character.character_data.add_ability_value(data)
	if !data.available_equipment.is_empty():
		for ed : EquipmentData in data.available_equipment:
			character.character_data.add_equipment_value(ed)
