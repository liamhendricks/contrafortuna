@tool
extends WorldEntity
class_name WorldButton

@export var activated : bool = false
@onready var debounce : Timer = $Debounce

func toggle(_cdata : CharacterData) -> void:
	pass
