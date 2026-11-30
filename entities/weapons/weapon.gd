extends Node3D
class_name Weapon

@onready var hitbox : Hitbox = $Hitbox

@export var character : Character

func _ready() -> void:
	hitbox.character = character
