extends JumpState
class_name WallKickState

@export var kick_power : float = 7.5
@export var rotation_lock_time : float = 0.25

var kick_normal : Vector3
var rotation_lock_timer : float = 0.0

func enter(data : Dictionary = {}) -> void:
	kick_normal = character.raycast_component.get_top_collision_normal()
	if kick_normal == Vector3.ZERO:
		machine.transition("wall_slide")
		return

	var shape : int = character.raycast_component.get_top_collision_shape()
	if character.character_data.active_wall_shape >= 0 && shape == character.character_data.active_wall_shape:
		machine.transition("wall_slide")
		return

	if character.character_data.active_wall_normal == kick_normal:
		machine.transition("wall_slide")
		return

	print("kick_normal ",kick_normal)
	print("active_wall_normal ",character.character_data.active_wall_normal)
	character.character_data.active_wall_shape = shape
	character.character_data.active_wall_normal = kick_normal
	character.movement_component.burst(kick_normal, kick_power)
	character.movement_component.rotation_lock(true)
	rotation_lock_timer = rotation_lock_time
	super(data)

func exit() -> void:
	character.movement_component.rotation_lock(false)

func process(delta : float) -> void:
	super(delta)
	rotation_lock_timer -= delta

func physics_process(delta : float) -> void:
	super(delta)
	if rotation_lock_timer > 0.0:
		character.movement_component.face_dir(-kick_normal, delta)
	else:
		if character.movement_component.rotation_locked:
			character.movement_component.rotation_lock(false)
