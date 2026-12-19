extends State
class_name MoveState

const STOP_BLEND : float = -1.0
const WALK_BLEND : float = 1.0
const IDLE_BLEND : float = 0.0
const THROW_BLEND : float = 0.0
const LAND_BLEND : float = -1.0
const FALL_F_BLEND : float = 1.0
const FALL_B_BLEND : float = 0.0
const BURST_BLEND : float = -1.0
const ANIM_BLEND_WEIGHT : float = 0.1

@export var movement_data : MovementData

func enter(_data : Dictionary = {}) -> void:
	character.movement_component.gravity = movement_data.gravity
	character.movement_component.acceleration = movement_data.acceleration
	character.movement_component.drag = movement_data.drag

func handle_transitions(_input_bucket : InputBucket) -> void:
	pass

func min_slide_velocity() -> bool:
	return character.velocity.length() < movement_data.min_velocity_len_to_slide

func can_attack() -> bool:
	return character.equipment_component.can_attack()
