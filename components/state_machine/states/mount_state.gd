extends State
class_name MountState

#TODO: await mount animation instead of timer
func enter(_data : Dictionary = {}) -> void:
	await character.get_tree().create_timer(0.2).timeout
	machine.transition("idle")
	return
