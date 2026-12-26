class_name FallState extends MoveState

@export var coyote_time : float = 0.1
@export var min_slide_velocity : float = -15.0

var coyote_timer : float = 0.0

func enter(data : Dictionary = {}) -> void:
	super(data)
	coyote_timer = coyote_time
	var ib : InputBucket = state_controller.get_input_bucket()
	ib.jump_intensity = InputBucket.BASE_INTENSITY
	set_anim("position/transition_request", "air")

func process(delta : float) -> void:
	coyote_timer -= delta

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	var val : float = get_anim("fall/blend_position")
	var fval : float = lerp(val, ib.movement_intensity, ANIM_BLEND_WEIGHT)
	set_anim("fall/blend_position", fval)
	var colliding : bool = character.raycast_component.any_top_colliding()
	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && can_burst():
		machine.transition("burst")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_ATTACKED) && can_attack():
		machine.transition("attack")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_SHIELDED) && can_shield():
		machine.transition("shield")
		return

	if character.is_on_floor():
		if ib.actions.has(InputBucket.MOVES.MOVING):
			machine.transition("run")
			return
		else:
			machine.transition("idle", {"land": true})
			return

	if character.raycast_component.ledge_collision():
		machine.transition("hang")
		return

	if colliding:
		if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.velocity.y > 0.0:
			machine.transition("wall_kick")
			return

		if character.character_data.can_slide() && character.velocity.y < 0.0 && character.velocity.y > min_slide_velocity:
			machine.transition("wall_slide")
			return

	else:
		if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && can_jump():
			machine.transition("jump")

func can_shield() -> bool:
	return character.character_data.can_shield()

func can_burst() -> bool:
	return character.character_data.can_burst()

func can_jump() -> bool:
	if character.character_data.can_jump() && coyote_timer > 0.0:
		return true
	return false
