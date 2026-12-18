extends JumpState
class_name BackFlipState

@export var flip_power : float = 1.0
var burst_dir : Vector3

func enter(data : Dictionary = {}) -> void:
	burst_dir = character.model_provider_component.basis.z
	if "dir" in data:
		burst_dir = data["dir"]
	character.movement_component.burst(burst_dir, flip_power)
	character.movement_component.rotation_lock(true)
	character.model_provider_component.tween_model_flip_rotation()
	super(data)

func exit() -> void:
	character.movement_component.rotation_lock(false)

func physics_process(delta : float) -> void:
	character.movement_component.face_dir(burst_dir, delta)

	if character.velocity.y < max_velocity_to_fall:
		machine.transition("fall")
		return

	if character.is_on_floor():
		machine.transition("idle", {"land": true})
		return
