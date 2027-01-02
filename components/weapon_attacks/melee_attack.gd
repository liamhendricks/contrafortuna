extends WeaponAttack
class_name MeleeAttacks

func on_weapon_attack() -> void:
	attack_finished.emit()
