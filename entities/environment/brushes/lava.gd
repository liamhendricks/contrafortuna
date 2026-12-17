extends Area3D
class_name Lava

func _ready() -> void:
	self.area_entered.connect(_on_area_entered)

func _on_area_entered(area : Area3D) -> void:
	if area is not Hurtbox:
		return

	var hb : Hurtbox = area
	hb.handle_environment_damage()
