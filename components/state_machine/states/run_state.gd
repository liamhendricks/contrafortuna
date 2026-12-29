extends MoveState
class_name RunState

func enter(data : Dictionary = {}) -> void:
	super(data)
	character.character_data.reset_actives()
	var ib : InputBucket = state_controller.get_input_bucket()
	ib.jump_intensity = InputBucket.BASE_INTENSITY
	character.character_data.active_slide = true
	character.model_provider_component.run_particles.emitting = true
	set_anim("position/transition_request", "ground")

func exit() -> void:
	character.model_provider_component.run_particles.emitting = false

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	var wval : Variant = get_anim("walk_blend/blend_amount")
	var wblend : float = wval
	var wrval : Variant = get_anim("walk_run/blend_position")
	var wrblend : float = wrval
	set_anim("walk_blend/blend_amount", lerp(wblend, WALK_BLEND, ANIM_BLEND_WEIGHT))
	if character.velocity.length() <= character.movement_component.max_speed / 2.5:
		set_anim("walk_run/blend_position", lerp(wrblend, 0.0, ANIM_BLEND_WEIGHT))
	else:
		set_anim("walk_run/blend_position", lerp(wrblend, ib.movement_intensity, ANIM_BLEND_WEIGHT))

	if !character.is_on_floor():
		machine.transition("fall")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_SHIELDED) && character.character_data.can_shield():
		machine.transition("shield")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_ATTACKED) && can_attack():
		machine.transition("attack")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.character_data.can_jump():
		machine.transition("jump")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && character.character_data.can_burst():
		machine.transition("burst")
		return

	if !ib.move_direction.is_zero_approx() && abs(character.velocity.length()) > character.movement_component.max_speed / 3.5:
		var angle : float = rad_to_deg(ib.move_direction.angle_to(character.velocity.normalized()))
		if angle > 120.0:
			machine.transition("brake")
			return

	if !ib.actions.has(InputBucket.MOVES.MOVING):
		machine.transition("idle")
		return
