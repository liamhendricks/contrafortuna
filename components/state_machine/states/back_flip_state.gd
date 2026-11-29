extends JumpState
class_name BackFlipState

@export var flip_power : float = 1.0

func enter(data : Dictionary = {}) -> void:
	character.movement_component.burst(character.model_provider_component.basis.z, flip_power)
	character.movement_component.rotation_lock(true)
	super(data)

func exit() -> void:
	character.movement_component.rotation_lock(false)

func physics_process(delta : float) -> void:
	super(delta)
