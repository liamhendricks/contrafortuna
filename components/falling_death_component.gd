extends Area3D
class_name FallingDeathComponent

func _on_area_entered(area : Area3D) -> void:
	if area is Hurtbox:
		var hb : Hurtbox = area
		hb.character.combat_component.die()
