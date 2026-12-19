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

	for ed : EquipmentData in data.available_equipment:
		equip_weapon(ed)
		character.character_data.equipped_weapon = ed.equipment_scene_path

func _on_level_entered(_level : Level) -> void:
	if character.character_data.equipped_weapon == "" || character.character_data.available_equipment.is_empty():
		return

	equip_weapon(character.character_data.available_equipment[0])

func switch_weapon(weapon_name : String) -> void:
	if !character.character_data.has_equipment_of_name(weapon_name):
		return

	character.character_data.equipped_weapon = weapon_name
	equip_weapon(character.character_data.available_equipment[0])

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

func can_attack() -> bool:
	return active_weapon != null && !active_weapon.active
