extends MoveState
class_name JumpState

@export var jump_height : float = 5.0
@export var min_velocity_to_rejump : float = 2.0
@export var min_rejump_time : float = 0.2
@export var max_velocity_to_fall : float = -1.0

var min_rejump_timer : float = 0.0

func enter(data : Dictionary = {}) -> void:
	super(data)
	var jump_height_final : float = jump_height
	if "height_mult" in data:
		var height_mult : float = data["height_mult"]
		jump_height_final *= height_mult

	character.movement_component.jump(jump_height_final)
	character.character_data.active_jump += 1
	character.character_data.active_slide = true
	min_rejump_timer = min_rejump_time
	character.model_provider_component.jump_particles.restart()
	set_anim("position/transition_request", "air")
	set_anim("jump_fall/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)

func process(delta : float) -> void:
	min_rejump_timer -= delta

func physics_process(_delta : float) -> void:
	if  min_rejump_timer > 0.0:
		return

	var ib : InputBucket = state_controller.get_input_bucket()
	var colliding : bool = character.raycast_component.any_top_colliding()
	if ib.actions.has(InputBucket.MOVES.JUST_ATTACKED) && can_attack():
		machine.transition("attack")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && can_burst():
		machine.transition("burst")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_SHIELDED) && can_shield():
		machine.transition("shield")
		return

	if character.raycast_component.ledge_collision() && min_slide_velocity():
		machine.transition("hang")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.velocity.y > min_velocity_to_rejump:
		if colliding:
			machine.transition("wall_kick")
			return

	if !ib.actions.has(InputBucket.MOVES.JUMPING):
		machine.transition("fall")
		return

	if character.velocity.y < max_velocity_to_fall:
		machine.transition("fall")
		return

	if colliding && character.velocity.y < 0.0 && min_slide_velocity() && character.character_data.can_slide():
		machine.transition("wall_slide")
		return

	if character.is_on_floor():
		machine.transition("idle", {"land": true})
		return

func can_shield() -> bool:
	return character.character_data.can_shield()

func can_burst() -> bool:
	return character.character_data.can_burst()

func can_jump() -> bool:
	return min_rejump_timer < 0.0 && character.character_data.can_jump()
