@tool
extends WorldButton
class_name TriggerButton

@export var target_save_id : String

func toggle(_cdata : CharacterData) -> void:
	var nodes : Array[Node] = get_tree().get_nodes_in_group(GameManager.GENERIC_ENTITY_GROUP)
	var target_node : SavedBrushEntity = null
	for node : Node in nodes:
		if node is SavedBrushEntity:
			var sbe : SavedBrushEntity = node
			if sbe.save_id == target_save_id:
				target_node = sbe
				break

	if target_node == null:
		return

	SignalBus.button_pressed.emit(self)
	target_node.execute()
