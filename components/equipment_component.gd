extends Node
class_name EquipmentComponent

@export var character : Character

var active_weapon : Weapon = null

func _ready() -> void:
	SignalBus.ability_collected.connect(_on_ability_collected)
	SignalBus.level_entered.connect(_on_level_entered)

func _on_ability_collected(data : CharacterData) -> void:
	if data.available_equipment.is_empty():
		return

	for k : String in data.available_equipment.keys():
		equip_weapon(data.available_equipment[k])
		character.character_data.equipped_weapon = data.available_equipment[k].equipment_scene_path

func _on_level_entered(_level : Level) -> void:
	if character.character_data.equipped_weapon == "":
		return

	equip_weapon(character.character_data.available_equipment[character.character_data.equipped_weapon])

func switch_weapon(weapon_name : String) -> void:
	if weapon_name not in character.character_data.available_equipment:
		return

	character.character_data.equipped_weapon = weapon_name
	equip_weapon(character.character_data.available_equipment[character.character_data.equipped_weapon])

func equip_weapon(ed : EquipmentData) -> void:
	for node : Node in character.model_provider_component.chest_attachment.get_children():
		node.queue_free()

	for node : Node in character.model_provider_component.hand_r_attachment.get_children():
		node.queue_free()

	var weapon_scene : PackedScene = load(ed.equipment_scene_path)
	var weapon : Weapon = weapon_scene.instantiate()
	weapon.character = character
	character.model_provider_component.hand_r_attachment.add_child(weapon)
	active_weapon = weapon
