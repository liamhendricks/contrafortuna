class_name InputComponent extends Node

@export var camera_component : CameraComponent
@export var area_detection_component : AreaDetectionComponent
@export var character : Character

var bucket : InputBucket

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	bucket = InputBucket.new()

func _unhandled_input(_event : InputEvent) -> void:
	if Input.is_action_just_pressed("exit"):
		get_tree().quit()
		return
	if Input.is_action_just_pressed("quicksave"):
		GameManager.write_save_game()
		return
	if Input.is_action_just_pressed("quickload"):
		GameManager.load_current_level()
		return
	if Input.is_action_just_pressed("interact"):
		if area_detection_component.closest_interaction != null:
			area_detection_component.closest_interaction.button.toggle(character.character_data)
		return

func _physics_process(_delta : float) -> void:
	set_input()

func set_input() -> void:
	bucket.actions.clear()
	bucket.input_direction = Input.get_vector("left", "right", "forward", "backward")
	bucket.movement_intensity = bucket.input_direction.length()
	var forward : Vector3 = -camera_component.global_transform.basis.z
	forward.y = 0.0
	forward = forward.normalized()

	var right : Vector3 = forward.cross(Vector3.UP)
	bucket.move_direction = (right * bucket.input_direction.x - forward * bucket.input_direction.y).limit_length(1.0)
	if bucket.input_direction == Vector2.ZERO:
		bucket.actions.append(InputBucket.MOVES.IDLING)
	else:
		bucket.actions.append(InputBucket.MOVES.MOVING)

	if Input.is_action_pressed("jump"):
		bucket.actions.append(InputBucket.MOVES.JUMPING)
		bucket.jump_intensity = lerp(bucket.jump_intensity, InputBucket.MAX_JUMP_INTENSITY, 0.75)
	else:
		bucket.jump_intensity = InputBucket.BASE_INTENSITY

	if Input.is_action_just_pressed("jump"):
		bucket.actions.append(InputBucket.MOVES.JUST_JUMPED)

	if Input.is_action_pressed("burst"):
		bucket.actions.append(InputBucket.MOVES.BURSTING)
		bucket.burst_intensity = lerp(bucket.burst_intensity, InputBucket.MAX_BURST_INTENSITY, 0.75)
	else:
		bucket.burst_intensity = lerp(bucket.burst_intensity, InputBucket.BASE_INTENSITY, 0.75)

	if Input.is_action_just_pressed("burst"):
		bucket.actions.append(InputBucket.MOVES.JUST_BURSTED)
		bucket.jump_intensity = InputBucket.BASE_INTENSITY

	if Input.is_action_pressed("shield"):
		bucket.actions.append(InputBucket.MOVES.SHIELDING)

	if Input.is_action_just_pressed("shield"):
		bucket.actions.append(InputBucket.MOVES.JUST_SHIELDED)

	if Input.is_action_just_pressed("attack"):
		bucket.actions.append(InputBucket.MOVES.JUST_ATTACKED)

	if bucket.input_direction.is_zero_approx() || bucket.input_direction == Vector2.ZERO:
		bucket.should_drag = true
	else:
		bucket.should_drag = false
