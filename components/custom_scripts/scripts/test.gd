extends CustomScript

const SAVE_ID : String = "WorldEntity_31_1_0"

func _init() -> void:
	SignalBus.gatherable_collected.connect(_on_gatherable_collected)

func _on_gatherable_collected(gatherable : Gatherable) -> void:
	if gatherable.save_id == SAVE_ID:
		execute()

func execute() -> void:
	executed = true
	script_executed.emit(executed)
