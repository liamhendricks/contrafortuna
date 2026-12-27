extends MoveState
class_name IdleState

func enter(data : Dictionary = {}) -> void:
	super(data)

	#reset
	character.character_data.reset_actives()
	var ib : InputBucket = state_controller.get_input_bucket()
	ib.jump_intensity = InputBucket.BASE_INTENSITY
	character.movement_component.rotation_lock(true)

	set_anim("fall/blend_position", FALL_B_BLEND)
	set_anim("position/transition_request", "ground")

	if "land" in data && data["land"] == true:
		set_anim("idle_land/blend_position", LAND_BLEND)
		set_anim("walk_blend/blend_amount", IDLE_BLEND)
		character.model_provider_component.jump_particles.restart()

func exit() -> void:
	character.movement_component.rotation_lock(false)

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	var ilval : Variant = get_anim("idle_land/blend_position")
	var wval : Variant = get_anim("walk_blend/blend_amount")
	var wblend : float = wval
	var ilblend : float = ilval
	set_anim("walk_blend/blend_amount", lerp(wblend, IDLE_BLEND, ANIM_BLEND_WEIGHT))
	set_anim("idle_land/blend_position", lerp(ilblend, IDLE_BLEND, ANIM_BLEND_WEIGHT / 1.5))

	if ib.actions.has(InputBucket.MOVES.JUST_ATTACKED) && can_attack():
		machine.transition("attack")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.character_data.can_jump():
		machine.transition("jump")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && character.character_data.can_burst():
		machine.transition("burst")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_SHIELDED) && character.character_data.can_shield():
		machine.transition("shield")
		return

	if !character.is_on_floor():
		machine.transition("fall")
		return
	else:
		if ib.actions.has(InputBucket.MOVES.MOVING):
			machine.transition("run")
			return
