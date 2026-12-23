extends CustomScript

const TOKEN_SAVE_ID : String = "WorldEntity_31_1_0"

func _init() -> void:
	SignalBus.gatherable_collected.connect(_on_gatherable_collected, Object.ConnectFlags.CONNECT_DEFERRED)

func _on_gatherable_collected(gatherable : Gatherable) -> void:
	if gatherable.save_id == TOKEN_SAVE_ID:
		execute()

func execute() -> void:
	executed = true
	var msg : String = """
You just collected your first token. Stealing these back is crucial for humanity. Interesting... the
door was unlocked. Try pressing (interact).
"""
	script_executed.emit(executed)
	UserInterface.open_menu("pause_info",{"message":msg})
