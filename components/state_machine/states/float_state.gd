extends MoveState
class_name FloatState

func enter(data : Dictionary = {}) -> void:
	super(data)

func physics_process(_delta : float) -> void:
	if character.is_on_floor():
		machine.transition("idle")
		return

	if !character.equipment_component.active_weapon.active:
		machine.transition("fall")
		return
