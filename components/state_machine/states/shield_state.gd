extends MoveState
class_name ShieldState

@export var bump_height : float = 1.0

func enter(data : Dictionary = {}) -> void:
	super(data)
	character.movement_component.jump(bump_height)
	set_anim("position/transition_request", "air")
	set_anim("activate_shield/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
	character.character_data.start_shield_timer()
	character.character_data.active_shield += 1
	character.movement_component.should_drag(true)

func exit() -> void:
	character.movement_component.should_drag(false)
	set_anim("activate_shield/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_ABORT)

func physics_process(_delta : float) -> void:
	var active : bool = get_anim("activate_shield/active")
	if !active:
		machine.transition("fall")
		return

	var colliding : bool = character.raycast_component.any_top_colliding()
	if colliding && character.velocity.y < 0.0 && min_slide_velocity() && character.character_data.can_slide():
		machine.transition("wall_slide")
		return

	var ib : InputBucket = state_controller.get_input_bucket()
	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED):
		if colliding:
			machine.transition("wall_kick")
			return

	if character.is_on_floor():
		machine.transition("idle", {"land": true})
		return
	else:
		if character.shield_timer.is_stopped():
			machine.transition("fall")
			return
