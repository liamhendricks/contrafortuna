extends CharacterBody3D
class_name Character

@onready var model_provider_component : ModelProviderComponent = $ModelProviderComponent
@onready var movement_component : MovementComponent = $MovementComponent
@onready var burst_timer : Timer = $BurstTimer
@onready var shield_timer : Timer = $ShieldTimer

@export var character_data : CharacterData
@export var raycast_component : RaycastComponent
@export var combat_component : CombatComponent

func _ready() -> void:
	character_data.init(self)
