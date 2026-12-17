@tool
extends WorldButton
class_name DoorButton

@export var door_id : String = ""
@export var activated : bool = false
@export var locked : bool = false

func toggle(cdata : CharacterData) -> void:
	if !debounce.is_stopped():
		return

	var unlocked : bool = false
	if locked:
		if "key" not in cdata.gatherable_data:
			return

		var data : GatherableData = cdata.gatherable_data["key"]
		if data.value <= 0:
			return

		locked = false
		data.value -= 1
		unlocked = true

	debounce.start()
	var nodes : Array[Node] = get_tree().get_nodes_in_group(GameManager.DOOR_GROUP)
	for node : Node in nodes:
		if node is not Door:
			continue

		var door : Door = node
		if door.door_id == door_id:
			activated = !activated
			SignalBus.button_pressed.emit(self)
			if unlocked:
				SignalBus.door_unlocked.emit(door)
			if activated:
				door.open_door()
			else:
				door.close_door()
			return

func get_log_info() -> String:
	return "For door = %s" % door_id
