extends CharacterBody3D
class_name Character

@onready var model_provider_component : ModelProviderComponent = $ModelProviderComponent
@onready var movement_component : MovementComponent = $MovementComponent
@onready var burst_timer : Timer = $BurstTimer
@onready var shield_timer : Timer = $ShieldTimer
@onready var hurtbox : Hurtbox = $HurtBox
@onready var state_machine : StateMachine = $StateMachine

@export var character_data : CharacterData
@export var raycast_component : RaycastComponent
@export var combat_component : CombatComponent
@export var camera_component : CameraComponent
@export var equipment_component : EquipmentComponent

func _ready() -> void:
	character_data.init(self)
	#model_provider_component.animation_provider_component.attack_start.connect()

func get_log_info() -> String:
	return "character = %s" % character_data.cname
