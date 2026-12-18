extends StaticBody3D
class_name PhaseBrush

@export var phase : CharacterData.PHASES

var shaders : Dictionary[CharacterData.PHASES, ShaderMaterial] = {
	CharacterData.PHASES.RED: load("res://assets/environment/phase_shader_red.tres"),
	CharacterData.PHASES.GREEN: load("res://assets/environment/phase_shader_green.tres"),
	CharacterData.PHASES.BLUE: load("res://assets/environment/phase_shader_blue.tres"),
}

func _func_godot_apply_properties(properties : Dictionary) -> void:
	phase = properties.get("phase", 0)
	set_phase()

func set_phase() -> void:
	for node : Node in get_children():
		if node is MeshInstance3D:
			var mi : MeshInstance3D = node
			mi.set_surface_override_material(0, shaders[phase])

	set_collision_layer_value(1, false)
	set_collision_mask_value(1, false)
	match(phase):
		CharacterData.PHASES.NONE:
			set_collision_layer_value(1, true)
			set_collision_layer_value(10, false)
			set_collision_layer_value(11, false)
			set_collision_layer_value(12, false)
			set_collision_mask_value(1, true)
			set_collision_mask_value(10, false)
			set_collision_mask_value(11, false)
			set_collision_mask_value(12, false)
		CharacterData.PHASES.RED:
			set_collision_layer_value(10, true)
			set_collision_layer_value(11, false)
			set_collision_layer_value(12, false)
			set_collision_mask_value(10, true)
			set_collision_mask_value(11, false)
			set_collision_mask_value(12, false)
		CharacterData.PHASES.GREEN:
			set_collision_layer_value(10, false)
			set_collision_layer_value(11, true)
			set_collision_layer_value(12, false)
			set_collision_mask_value(10, false)
			set_collision_mask_value(11, true)
			set_collision_mask_value(12, false)
		CharacterData.PHASES.BLUE:
			set_collision_layer_value(10, false)
			set_collision_layer_value(11, false)
			set_collision_layer_value(12, true)
			set_collision_mask_value(10, false)
			set_collision_mask_value(11, false)
			set_collision_mask_value(12, true)
