extends CanvasLayer

@onready var menu_container : Control = $Menus
@onready var game_ui : GameUI = $GameUI

var menus : Dictionary[String, Menu] = {}

func _on_level_entered(_level : Level) -> void:
	game_ui.init(GameManager.player)

func _ready() -> void:
	SignalBus.menu_closed.connect(_on_menu_closed)
	SignalBus.level_entered.connect(_on_level_entered)
	game_ui.hide()
	for node : Node in menu_container.get_children():
		var menu : Menu = node
		menus[menu.menu_name] = menu

func open_menu(key : String, data : Dictionary) -> void:
	for k : String in menus.keys():
		var menu : Menu = menus[k]
		menu.close_menu()

	menus[key].open_menu(data)

func _on_menu_closed(_menu : Menu) -> void:
	game_ui.show()
