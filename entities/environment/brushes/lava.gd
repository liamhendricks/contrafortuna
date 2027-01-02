extends Area3D
class_name Lava

var shader : ShaderMaterial = load("res://assets/environment/lava.tres")

func _ready() -> void:
	self.area_entered.connect(_on_area_entered)

func _on_area_entered(area : Area3D) -> void:
	if area is not Hurtbox:
		return

	var hb : Hurtbox = area
	hb.handle_environment_damage()

func _func_godot_build_complete() -> void:
	for node : Node in get_children():
		if node is MeshInstance3D:
			var mi : MeshInstance3D = node
			mi.material_overlay = shader
