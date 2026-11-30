extends Area3D
class_name Hurtbox

@export var character : Character

func handle_collision(hb : Hitbox) -> void:
	character.combat_component.calculate_damage(hb.character.character_data.combat_data)
