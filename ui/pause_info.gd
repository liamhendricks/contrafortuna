extends Menu

@onready var label : Label = $MarginContainer/PanelContainer/VBoxContainer/Label

func open_menu(data : Dictionary) -> void:
	super(data)
	if "message" not in data:
		return

	label.text = data["message"]
	
	GameManager.pause_game(true)

func _on_button_pressed() -> void:
	close_menu()
	GameManager.pause_game(false)
