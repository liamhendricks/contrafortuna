extends StaticBody3D
class_name PhaseBrush

@export var phase : CharacterData.PHASES

func _func_godot_apply_properties(properties : Dictionary) -> void:
	for k : String in properties.keys():
		set(k, properties.get(k))

func _func_godot_build_complete() -> void:
	set_phase()

func set_phase() -> void:
	match(phase):
		CharacterData.PHASES.NONE:
			set_collision_layer_value(10, false)
			set_collision_layer_value(11, false)
			set_collision_layer_value(12, false)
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
