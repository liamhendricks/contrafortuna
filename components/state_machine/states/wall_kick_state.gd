extends JumpState
class_name WallKickState

@export var kick_power : float = 7.5
@export var rotation_lock_time : float = 0.25

var kick_normal : Vector3
var rotation_lock_timer : float = 0.0

func enter(data : Dictionary = {}) -> void:
	kick_normal = character.raycast_component.get_top_collision_normal()
	if kick_normal == Vector3.ZERO:
		machine.transition("wall_slide")
		return

	var shape : int = character.raycast_component.get_top_collision_shape()
	if character.character_data.active_wall_shape >= 0 && shape == character.character_data.active_wall_shape:
		machine.transition("wall_slide")
		return

	if character.character_data.active_wall_normal == kick_normal:
		machine.transition("wall_slide")
		return

	character.character_data.active_wall_shape = shape
	character.character_data.active_wall_normal = kick_normal
	character.movement_component.burst(kick_normal, kick_power)
	character.movement_component.rotation_lock(true)
	character.movement_component.should_drag(true)
	rotation_lock_timer = rotation_lock_time

	super(data)

func exit() -> void:
	character.movement_component.rotation_lock(false)
	character.movement_component.should_drag(false)

func process(delta : float) -> void:
	super(delta)
	rotation_lock_timer -= delta

func physics_process(delta : float) -> void:
	var colliding : bool = character.raycast_component.any_top_colliding()
	var ib : InputBucket = state_controller.get_input_bucket()
	if ib.actions.has(InputBucket.MOVES.JUST_ATTACKED) && can_attack():
		machine.transition("attack")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && can_burst():
		machine.transition("burst")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_SHIELDED) && can_shield():
		machine.transition("shield")
		return

	if character.raycast_component.ledge_collision():
		machine.transition("hang")
		return


	if character.velocity.y < max_velocity_to_fall:
		machine.transition("fall")
		return

	if colliding && character.velocity.y < 0.0 && character.character_data.can_slide():
		machine.transition("wall_slide")
		return

	if character.is_on_floor():
		machine.transition("idle", {"land": true})
		return
	if rotation_lock_timer > 0.0:
		character.movement_component.face_dir(-kick_normal, delta)
	else:
		if character.movement_component.rotation_locked:
			character.movement_component.rotation_lock(false)
