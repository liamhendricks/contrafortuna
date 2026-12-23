extends Node

const message_method : String = "get_message_info"

func _ready() -> void:
	SignalBus.game_saved.connect(_message_pop.bind("game saved"))
	SignalBus.ability_collected.connect(_message_pop)
	SignalBus.equipment_collected.connect(_message_pop)

func _message_pop(...args : Array[Variant]) -> void:
	if args.is_empty():
		return

	var msg : String = ""
	for arg : Variant in args:
		if typeof(arg) == TYPE_OBJECT:
			var obj : Object = null
			if arg is Object:
				obj = arg
			if obj == null:
				continue
			if obj.has_method(message_method):
				msg += obj.call(message_method) + " "
		if typeof(arg) == TYPE_STRING:
			msg += arg

	UserInterface.open_menu("pause_info", {"message": msg})
