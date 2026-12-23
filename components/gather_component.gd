extends Node
class_name GatherComponent

@export var character : Character

func _ready() -> void:
	SignalBus.gatherable_collected.connect(_on_gatherable_collected)
	SignalBus.ability_collected.connect(_on_ability_collected)
	SignalBus.equipment_collected.connect(_on_equipment_collected)

func _on_gatherable_collected(gatherable : Gatherable) -> void:
	character.character_data.add_gatherable_value(gatherable.gatherable_data)

func _on_ability_collected(data : CharacterData) -> void:
	character.character_data.add_ability_value(data)

func _on_equipment_collected(data : EquipmentData) -> void:
	character.character_data.add_equipment_value(data)
