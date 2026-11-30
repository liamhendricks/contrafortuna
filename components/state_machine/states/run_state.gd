extends MoveState
class_name RunState

func enter(data : Dictionary = {}) -> void:
	super(data)
	character.character_data.active_jump = 0
	character.character_data.active_burst = 0
	var ib : InputBucket = state_controller.get_input_bucket()
	ib.intensity = InputBucket.BASE_INTENSITY
	character.character_data.active_slide = true

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.character_data.can_jump():
		machine.transition("jump")
		return
	if ib.actions.has(InputBucket.MOVES.JUST_BURSTED) && character.character_data.can_burst():
		machine.transition("burst")
		return
	if !ib.actions.has(InputBucket.MOVES.MOVING):
		machine.transition("idle")
		return
