extends State
class_name MountState

func enter(_data : Dictionary = {}) -> void:
	character.movement_component.freeze(true)
	set_anim("position/transition_request", "hang")
	set_anim("hang_mount/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
	#character.model_provider_component.animation_provider_component.advance_anim()

func exit() -> void:
	character.movement_component.freeze(false)

func physics_process(_delta : float) -> void:
	var active : bool = get_anim("hang_mount/active")
	if !active:
		machine.transition("idle")
		return
