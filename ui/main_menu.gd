extends Control

func _on_test_button_pressed() -> void:
	GameManager.load_save_game("quicksave", "test_arena")

func _on_start_button_pressed() -> void:
	GameManager.load_save_game("slot1", "tutorial")
