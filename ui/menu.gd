extends Control
class_name Menu

@export var menu_name : String = ""

func open_menu(_data : Dictionary) -> void:
	visible = true

func close_menu() -> void:
	visible = false
	SignalBus.menu_closed.emit(self)
