extends State
class_name HangState

var ledge_point : Vector3 = Vector3.ZERO

func enter(data : Dictionary = {}) -> void:
	super(data)
	ledge_point = character.raycast_component.get_ledge_collision_point()
	if ledge_point == Vector3.ZERO:
		machine.transition("wall_slide")
		return

	character.movement_component.freeze(true)

func exit() -> void:
	character.movement_component.freeze(false)

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED):
		character.movement_component.set_location(ledge_point)
		machine.transition("mount")
		return
