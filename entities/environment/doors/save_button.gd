@tool
extends WorldButton
class_name SaveButton

@onready var color_change: ColorChangeComponent = $ColorChangeComponent
@onready var rotator : TweenVectorComponent = $TweenVectorComponent3

func toggle(_cdata : CharacterData) -> void:
	if !debounce.is_stopped():
		return

	color_change.start()
	rotator.start()
	debounce.start()
	GameManager.write_save_game()
	SignalBus.game_saved.emit()
