class_name MovementComponent extends Node

@export var state_controller : StateController
@export var body_to_move : Character
@export var rotation_speed : float = 10.0
@export var max_speed : float = 20.0
@export var max_floor_angle : float = 0.78

var acceleration : float = 50.0
var gravity : float = 9.8
var drag : float = 75.0
var velocity : Vector3 = Vector3.ZERO
var frozen : bool = false
var rotation_locked : bool = false
var dragging : bool = false

func _ready() -> void:
	await body_to_move.ready
	body_to_move.floor_max_angle = max_floor_angle

func jump(height : float = 2.0) -> void:
	velocity.y = sqrt(2.0 * gravity * height)

func burst(dir : Vector3, power : float) -> void:
	var burst_power : float = sqrt(2.0 * power * power)
	var burst_dir : Vector3 = dir * burst_power
	velocity += burst_dir

func freeze(f : bool) -> void:
	frozen = f

func rotation_lock(rl : bool) -> void:
	rotation_locked = rl

func should_drag(d : bool) -> void:
	dragging = d

func _physics_process(delta : float) -> void:
	if frozen:
		body_to_move.velocity = Vector3.ZERO
		velocity = Vector3.ZERO
		return

	var input_bucket : InputBucket = state_controller.get_input_bucket()
	var dir : Vector3 = state_controller.get_input_bucket().move_direction
	dir.y = 0.0
	dir = dir.limit_length(1.0)

	var vertical_velocity : float = velocity.y
	var horizontal_velocity : Vector3 = Vector3(velocity.x, 0.0, velocity.z)

	# apply drag if no input
	if input_bucket.should_drag || dragging:
		horizontal_velocity = horizontal_velocity.move_toward(Vector3.ZERO, drag * delta)
	else:
		var s : float = clamp(body_to_move.character_data.speed, 0.0, max_speed)
		horizontal_velocity = horizontal_velocity.move_toward(dir * s, acceleration * delta)
		if !rotation_locked:
			face_dir(-dir, delta)

	# re-apply vertical velocity
	velocity = horizontal_velocity
	var computed_gravity : float = max(0.0, gravity - input_bucket.jump_intensity)
	velocity.y = vertical_velocity - computed_gravity * delta

	# apply movement to the character
	body_to_move.velocity = velocity
	body_to_move.move_and_slide()
	velocity = body_to_move.velocity

func face_dir(dir : Vector3, delta : float) -> void:
	var from : Node3D = body_to_move.model_provider_component
	var target_angle : float = atan2(dir.x, dir.z)
	from.rotation.y = lerp_angle(from.rotation.y, target_angle, rotation_speed * delta)

func face_dir_immediate(dir : Vector3) -> void:
	body_to_move.model_provider_component.basis = Basis.looking_at(dir, Vector3.UP)

func set_location(loc : Vector3) -> void:
	body_to_move.global_transform.origin = loc
