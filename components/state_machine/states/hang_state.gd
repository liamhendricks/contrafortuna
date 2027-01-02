extends State
class_name HangState

@export var ledge_point_diff : float = 2.1
@export var hang_height_mult : float = 0.5

var ledge_point : Vector3 = Vector3.ZERO
var ledge_normal : Vector3 = Vector3.ZERO

func enter(data : Dictionary = {}) -> void:
	super(data)
	ledge_point = character.raycast_component.get_ledge_collision_point()
	if ledge_point == Vector3.ZERO:
		machine.transition("wall_slide")
		return

	ledge_normal = character.raycast_component.get_bot_collision_normal()
	if ledge_normal == Vector3.ZERO:
		machine.transition("wall_slide")
		return

	if character.is_on_ceiling():
		machine.transition("wall_slide")
		return

	set_anim("position/transition_request", "hang")
	character.movement_component.set_location(Vector3(character.global_transform.origin.x, ledge_point.y - ledge_point_diff, character.global_transform.origin.z))
	character.movement_component.freeze(true)

func exit() -> void:
	character.movement_component.freeze(false)

func physics_process(delta : float) -> void:
	character.movement_component.face_dir(ledge_normal, delta)
	var ib : InputBucket = state_controller.get_input_bucket()
	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED):
		machine.transition("jump", {"height_mult": hang_height_mult})
		return

	if ib.input_direction == Vector2.DOWN:
		character.raycast_component.set_pause_timer()
		machine.transition("fall")
		return
