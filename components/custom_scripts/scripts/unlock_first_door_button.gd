extends CustomScript

const TOKEN_SAVE_ID : String = "WorldEntity_31_1_0"
const BUTTON_SAVE_ID : String = "WorldEntity_42_1_3"

func _init() -> void:
	SignalBus.gatherable_collected.connect(_on_gatherable_collected)

func _on_gatherable_collected(gatherable : Gatherable) -> void:
	if gatherable.save_id == TOKEN_SAVE_ID:
		execute()

func execute() -> void:
	executed = false
	var nodes : Array[Node] = GameManager.get_nodes_in_group("buttons")
	for node : Node in nodes:
		if node is not WorldButton:
			continue

		var button : WorldButton = node
		if button.save_id == BUTTON_SAVE_ID:
			button.locked = false
			executed = true
			script_executed.emit(executed)
			return
