extends JumpState
class_name WallKickState

@export var kick_power : float = 7.5

var kick_normal : Vector3

func enter(data : Dictionary = {}) -> void:
	kick_normal = character.raycast_component.get_top_collision_normal()
	if kick_normal == Vector3.ZERO:
		machine.transition("wall_slide")
		return

	character.movement_component.burst(kick_normal, kick_power)
	character.movement_component.rotation_lock(true)
	super(data)

func exit() -> void:
	character.movement_component.rotation_lock(false)

func physics_process(delta : float) -> void:
	super(delta)
	var ib : InputBucket = state_controller.get_input_bucket()
	var colliding : bool = character.raycast_component.any_top_colliding()
	character.movement_component.face_dir(character.model_provider_component, -kick_normal, delta)
	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.velocity.y < min_velocity_to_rejump:
		if colliding:
			machine.transition("wall_kick")
			return
