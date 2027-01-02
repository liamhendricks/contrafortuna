extends Node3D
class_name Weapon

@export var character : Character
@export var weapon_attacks : Array[WeaponAttack]
@export var weapon_name : String
@export var combat_data : CombatData
@export var weapon_model : PackedScene
@export var expos : Vector3
@export var exrot : Vector3

var active : bool = false
var model : Node3D

func _ready() -> void:
	if character == null || character.hurtbox == null:
		return

	position = expos
	rotation = exrot
	model = weapon_model.instantiate()
	add_child(model)

func attack(attack_name : String) -> void:
	for wep_attack : WeaponAttack in weapon_attacks:
		if wep_attack.attack_name == attack_name:
			active = true
			model.hide()
			wep_attack.on_weapon_attack()
			return

func _on_projectile_attack_finished() -> void:
	active = false
	model.show()

func _on_melee_attack_finished() -> void:
	active = false
	model.show()
