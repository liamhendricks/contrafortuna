extends CanvasLayer

@onready var menu_container : Control = $Menus

var menus : Dictionary[String, Menu] = {}

func _ready() -> void:
	for node : Node in menu_container.get_children():
		var menu : Menu = node
		menus[menu.menu_name] = menu

func open_menu(key : String, data : Dictionary) -> void:
	for k : String in menus.keys():
		var menu : Menu = menus[k]
		menu.close_menu()

	menus[key].open_menu(data)
