extends MoveState
class_name AttackState


func enter(data : Dictionary = {}) -> void:
	super(data)

func exit() -> void:
	set_anim("attack/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
	character.model_provider_component.animation_provider_component.advance_anim()
	character.equipment_component.active_weapon.attack("melee")

func physics_process(_delta : float) -> void:
	var active : bool = get_anim("attack/active")
	if active:
		return

	machine.transition("idle")
	return
