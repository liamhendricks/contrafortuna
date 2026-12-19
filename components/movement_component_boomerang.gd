extends MovementComponent

func _ready() -> void:
	await body_to_move.ready
	body_to_move.floor_max_angle = max_floor_angle

func _physics_process(delta : float) -> void:
	return
