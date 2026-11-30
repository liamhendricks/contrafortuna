extends State
class_name MountState

#TODO: await mount animation instead of timer
func enter(_data : Dictionary = {}) -> void:
	character.movement_component.freeze(true)
	await character.get_tree().create_timer(0.2).timeout
	character.movement_component.freeze(false)
	machine.transition("idle")
	return
