extends MoveState
class_name JumpState

@export var jump_height : float = 5.0
@export var min_velocity_to_rejump : float = 2.0
@export var max_velocity_to_fall : float = -1.0

func enter(data : Dictionary = {}) -> void:
	super(data)
	character.movement_component.jump(jump_height)
	character.character_data.active_jump += 1
	character.character_data.active_slide = true

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	var colliding : bool = character.raycast_component.any_top_colliding()
	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && can_burst():
		machine.transition("burst")
		return

	if character.raycast_component.ledge_collision():
		machine.transition("hang")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.velocity.y < min_velocity_to_rejump && can_jump():
		if colliding:
			machine.transition("wall_kick")
			return

	if colliding && character.velocity.y < 0.0 && character.character_data.can_slide():
		machine.transition("wall_slide")
		return

	if character.velocity.y < max_velocity_to_fall:
		machine.transition("fall")
		return

	if character.is_on_floor():
		machine.transition("idle")
		return

func can_burst() -> bool:
	return character.character_data.can_burst()

func can_jump() -> bool:
	return character.character_data.can_jump()
