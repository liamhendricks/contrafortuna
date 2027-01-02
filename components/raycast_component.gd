extends Node3D
class_name RaycastComponent

@onready var pause_timer : Timer = $PauseTimer

@export var top_container : Node3D
@export var bot_container : Node3D
@export var shadow_container : Node3D
@export var ledge_container : Node3D

var top_rays : Array[RayCast3D]
var bot_rays : Array[RayCast3D]
var shadow_rays : Array[RayCast3D]
var ledge_rays : Array[RayCast3D]

func _ready() -> void:
	top_rays.clear()
	bot_rays.clear()
	shadow_rays.clear()
	pause_timer.timeout.connect(_on_pause_timeout)

	for child : Node in bot_container.get_children():
		if child is RayCast3D:
			bot_rays.append(child)

	for child : Node in top_container.get_children():
		if child is RayCast3D:
			top_rays.append(child)

	for child : Node in shadow_container.get_children():
		if child is RayCast3D:
			shadow_rays.append(child)

	for child : Node in ledge_container.get_children():
		if child is RayCast3D:
			ledge_rays.append(child)

func set_pause_timer() -> void:
	pause_timer.start()
	_set_rays_enabled(false)

func _set_rays_enabled(e : bool) -> void:
	for ray : RayCast3D in top_rays:
		ray.enabled = e

	for ray : RayCast3D in bot_rays:
		ray.enabled = e

func any_top_colliding() -> bool:
	for ray : RayCast3D in top_rays:
		if ray.is_colliding():
			return true

	return false

func any_bot_colliding() -> bool:
	for ray : RayCast3D in bot_rays:
		if ray.is_colliding():
			return true

	return false

func get_top_collider() -> Object:
	for ray : RayCast3D in top_rays:
		if ray.is_colliding():
			return ray.get_collider()

	return null

func get_top_collision_shape() -> int:
	for ray : RayCast3D in top_rays:
		if ray.is_colliding():
			return ray.get_collider_shape()

	return -1

func get_bot_collider() -> Object:
	for ray : RayCast3D in bot_rays:
		if ray.is_colliding():
			return ray.get_collider()

	return null

func get_top_collision_normal() -> Vector3:
	for ray : RayCast3D in top_rays:
		if ray.is_colliding():
			return ray.get_collision_normal()

	return Vector3.ZERO

func get_top_collision_point() -> Vector3:
	for ray : RayCast3D in top_rays:
		if ray.is_colliding():
			return ray.get_collision_point()

	return Vector3.ZERO

func get_bot_collision_normal() -> Vector3:
	for ray : RayCast3D in bot_rays:
		if ray.is_colliding():
			return ray.get_collision_normal()

	return Vector3.ZERO

func get_ledge_collision_point() -> Vector3:
	for ray : RayCast3D in ledge_rays:
		if ray.is_colliding():
			return ray.get_collision_point()

	return Vector3.ZERO

func get_shadow_collision_point() -> Vector3:
	for ray : RayCast3D in shadow_rays:
		if ray.is_colliding():
			return ray.get_collision_point()

	return Vector3.ZERO

func ledge_collision() -> bool:
	return !any_top_colliding() && any_bot_colliding()

func _on_pause_timeout() -> void:
	_set_rays_enabled(true)
