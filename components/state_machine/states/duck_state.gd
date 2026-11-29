extends IdleState
class_name DuckState

func enter(data : Dictionary = {}) -> void:
	super(data)

func physics_process(delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	if !ib.actions.has(InputBucket.MOVES.DUCKING):
		machine.transition("idle")
		return

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED):
		machine.transition("back_flip")
		return
	super(delta)
