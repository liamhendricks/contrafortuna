extends Menu

@onready var label : Label = $VBoxContainer/PanelContainer/MarginContainer/Label
@onready var timer : Timer = $Timer

func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)

func open_menu(data : Dictionary) -> void:
	super(data)
	if "message" not in data:
		return

	var msg : String = data["message"]
	label.text = msg
	timer.start()

func _on_timer_timeout() -> void:
	close_menu()
