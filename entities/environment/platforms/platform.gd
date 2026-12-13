extends AnimatableBody3D
class_name Platform

@export var moving : bool = false
@export var bounce : float = 0.2
@export var bounce_time : float = 1.0

func _ready() -> void:
	if moving:
		await get_tree().create_timer(GameManager.rng.randf_range(0.0, 1.0)).timeout
		var tween : Tween = get_tree().create_tween()
		tween.tween_property(self, "position:y", bounce, bounce_time).as_relative()
		tween.tween_property(self, "position:y", -bounce, bounce_time).as_relative()
		tween.set_loops()
