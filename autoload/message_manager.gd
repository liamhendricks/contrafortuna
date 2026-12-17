extends Node

func _ready() -> void:
	SignalBus.game_saved.connect(_message_pop.bind("game saved"))

func _message_pop(msg : String) -> void:
	UserInterface.open_menu("pause_info", {"message": msg})
