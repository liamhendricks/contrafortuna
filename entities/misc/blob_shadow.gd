extends Decal

@export var down_ray_cast : RayCast3D

func _process(_delta: float) -> void:
	if down_ray_cast == null:
		return

	if down_ray_cast.is_colliding():
		global_transform.origin = down_ray_cast.get_collision_point()
