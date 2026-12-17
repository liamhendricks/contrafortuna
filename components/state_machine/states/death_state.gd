extends State
class_name DeathState

func enter(_data : Dictionary = {}) -> void:
	character.movement_component.freeze(true)
	
