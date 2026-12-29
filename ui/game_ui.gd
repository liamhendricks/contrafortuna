class_name GameUI extends Control

@onready var label : Label = $GridContainer/VBoxContainer/Label
@onready var shield_bar : ProgressBar = $GridContainer/VBoxContainer/ShieldTime

var player : Character

func _ready() -> void:
	set_process(false)

func init(_p : Character) -> void:
	player = _p
	shield_bar.max_value = player.character_data.shield_time
	shield_bar.value = player.character_data.shield_time
	label.text = "jumps: %d" % (player.character_data.total_jumps - player.character_data.active_jump)
	SignalBus.ability_collected.connect(_on_ability_collected, Object.ConnectFlags.CONNECT_DEFERRED)
	show_ui()
	set_process(true)

func _process(_delta : float) -> void:
	label.text = "jumps: %d" % (player.character_data.total_jumps - player.character_data.active_jump)
	if player.character_data.active_shield_timer == player.character_data.shield_time:
		shield_bar.value = player.character_data.active_shield_timer
		return

	shield_bar.value = player.character_data.active_shield_timer

func _on_ability_collected(data : CharacterData) -> void:
	if data.shield_time > 0.0:
		shield_bar.max_value = player.character_data.shield_time

func show_ui() -> void:
	show()

func hide_ui() -> void:
	hide()
