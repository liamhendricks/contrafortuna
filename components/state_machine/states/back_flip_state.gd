extends JumpState
class_name BackFlipState

@export var flip_power : float = 1.0

func enter(data : Dictionary = {}) -> void:
	var burst_dir : Vector3 = character.model_provider_component.basis.z
	if "dir" in data:
		burst_dir = data["dir"]
	character.movement_component.burst(burst_dir, flip_power)
	character.movement_component.rotation_lock(true)
	character.model_provider_component.tween_model_flip_rotation()
	super(data)

func exit() -> void:
	character.movement_component.rotation_lock(false)

func physics_process(delta : float) -> void:
	super(delta)
