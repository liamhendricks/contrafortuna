extends Node3D
class_name Weapon

@onready var hitbox : Hitbox = $Hitbox

@export var character : Character
@export var weapon_name : String
@export var combat_data : CombatData
@export var expos : Vector3
@export var exrot : Vector3

var active : bool = false

func _ready() -> void:
	hitbox.active = false
	if character == null || character.hurtbox == null:
		return

	hitbox.add_exception(character.hurtbox)
	character.model_provider_component.animation_provider_component.attack_start.connect(_on_attack_start)
	character.model_provider_component.animation_provider_component.attack_stop.connect(_on_attack_stop)
	position = expos
	rotation = exrot

func _on_attack_start() -> void:
	active = true
	hitbox.active = true

func _on_attack_stop() -> void:
	active = false
	hitbox.active = false
