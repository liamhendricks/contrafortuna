extends CharacterBody3D
class_name Character

@onready var model_provider_component : ModelProviderComponent = $ModelProviderComponent
@onready var movement_component : MovementComponent = $MovementComponent

@export var character_data : CharacterData
@export var raycast_component : RaycastComponent

func _ready() -> void:
	character_data.init(self)
