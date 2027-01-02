extends MoveState
class_name ShieldState

@export var bump_height : float = 1.0
@export var high_jump_base_dec : float = 0.1

func enter(data : Dictionary = {}) -> void:
	super(data)
	character.movement_component.jump(bump_height)
	set_anim("position/transition_request", "air")
	set_anim("activate_shield/blend_amount", SHIELD_BLEND)
	character.character_data.active_shield_timer -= high_jump_base_dec
	character.movement_component.should_drag(true)

func exit() -> void:
	character.movement_component.should_drag(false)
	set_anim("activate_shield/blend_amount", IDLE_BLEND)

func process(delta : float) -> void:
	if !character.is_on_floor():
		character.character_data.active_shield_timer -= delta

func physics_process(_delta : float) -> void:
	var colliding : bool = character.raycast_component.any_top_colliding()
	var ib : InputBucket = state_controller.get_input_bucket()
	if ib.actions.has(InputBucket.MOVES.JUST_ATTACKED) && can_attack():
		machine.transition("throw")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED):
		var down_point : Vector3 = character.raycast_component.get_shadow_collision_point()
		var wall_point : Vector3 = character.raycast_component.get_top_collision_point()
		var ddist : float = character.global_position.distance_to(down_point)
		var wdist : float = character.global_position.distance_to(wall_point)
		if colliding && ddist > wdist:
			machine.transition("wall_kick")
			return

		elif character.character_data.can_jump():
			machine.transition("high_jump")
			return

	if !ib.actions.has(InputBucket.MOVES.SHIELDING) || !character.character_data.can_shield():
		if character.is_on_floor():
			machine.transition("idle", {"land": true})
			return
		else:
			machine.transition("fall")
			return
