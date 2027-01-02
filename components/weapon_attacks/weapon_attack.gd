extends Node
class_name WeaponAttack

signal attack_finished()

@export var weapon : Weapon
@export var attack_name : String

func on_weapon_attack() -> void:
	pass
