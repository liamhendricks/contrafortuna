extends MoveState
class_name IdleState

@export var min_stop_time : float = 0.12

var min_stop_timer : float = 0.0

func enter(data : Dictionary = {}) -> void:
	super(data)

	#reset
	character.character_data.active_wall_shape = -1
	character.character_data.active_jump = 0
	character.character_data.active_burst = 0
	character.character_data.active_shield = 0
	var ib : InputBucket = state_controller.get_input_bucket()
	ib.jump_intensity = InputBucket.BASE_INTENSITY
	character.character_data.active_slide = true
	set_anim("fall/blend_position", FALL_B_BLEND)
	set_anim("position/transition_request", "ground")

	if character.velocity.length() > 5.0 && character.velocity.length() > character.character_data.speed - 2.0:
		set_anim("walk_blend/blend_amount", STOP_BLEND)
		min_stop_timer = min_stop_time
	else:
		min_stop_timer = -1

	if "land" in data && data["land"] == true:
		set_anim("land_fall/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)

func process(delta : float) -> void:
	min_stop_timer -= delta

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	var wval : Variant = get_anim("walk_blend/blend_amount")
	var wblend : float = wval
	if min_stop_timer < 0.0:
		set_anim("walk_blend/blend_amount", lerp(wblend, IDLE_BLEND, ANIM_BLEND_WEIGHT))

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.character_data.can_jump():
		machine.transition("jump")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && character.character_data.can_burst():
		machine.transition("burst")
		return

	if !character.is_on_floor():
		machine.transition("fall")
		return
	else:
		if ib.actions.has(InputBucket.MOVES.MOVING):
			machine.transition("run")
			return
