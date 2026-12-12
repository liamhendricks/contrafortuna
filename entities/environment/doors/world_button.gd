@tool
extends WorldEntity
class_name WorldButton

@onready var debounce : Timer = $Debounce

@export var door_id : String = ""
@export var locked : bool = false
@export var activated : bool = false

func toggle() -> void:
	if !debounce.is_stopped() || locked:
		return

	debounce.start()
	var nodes : Array[Node] = get_tree().get_nodes_in_group(GameManager.DOOR_GROUP)
	for node : Node in nodes:
		if node is not Door:
			continue

		var door : Door = node
		if door.door_id == door_id:
			activated = !activated
			SignalBus.button_pressed.emit(self)
			if activated:
				door.open_door()
			else:
				door.close_door()
			return

func get_log_info() -> String:
	return "For door = %s" % door_id
