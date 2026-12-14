extends MoveState
class_name BurstState

@export var min_burst_time : float = 0.25
@export var burst_power : float = 5.0

var min_burst_timer : float = 0.0

func enter(data : Dictionary = {}) -> void:
	super(data)
	character.movement_component.burst(-character.model_provider_component.basis.z, burst_power)
	min_burst_timer = min_burst_time
	#character.model_provider_component.tween_model_flip_rotation(1, 0.4, "z")
	character.character_data.start_burst_timer()
	character.character_data.active_burst += 1
	set_anim("position/transition_request", "air")
	set_anim("fall/blend_position", BURST_BLEND)

func exit() -> void:
	set_anim("fall/blend_position", FALL_B_BLEND)

func process(delta : float) -> void:
	min_burst_timer -= delta

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	var val : float = get_anim("fall/blend_position")
	var ival : float = max(ib.movement_intensity, ib.burst_intensity)
	var blend : float = lerp(val, ival * -1.0, ANIM_BLEND_WEIGHT)
	set_anim("fall/blend_position", clamp(blend, -1.0, 1.0))
	var colliding : bool = character.raycast_component.any_top_colliding()
	if colliding && character.velocity.y < 0.0 && min_slide_velocity() && character.character_data.can_slide():
		machine.transition("wall_slide")
		return

	if !character.is_on_floor():
		if character.burst_timer.is_stopped():
			machine.transition("fall")
			return
		if min_burst_timer < 0.0 && !ib.actions.has(InputBucket.MOVES.BURSTING) && !ib.actions.has(InputBucket.MOVES.JUST_BURSTED):
			machine.transition("fall")
			return
	else:
		if character.burst_timer.is_stopped():
			machine.transition("idle")
			return

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && can_jump() && min_burst_timer < 0.0:
		machine.transition("jump")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_SHIELDED) && can_shield():
		machine.transition("shield")
		return

func can_shield() -> bool:
	return character.character_data.can_shield()

func can_jump() -> bool:
	return character.character_data.can_jump()
