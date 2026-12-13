extends Node
class_name TweenComponent

@export var node : Node3D
@export var position_tween_dist : float = 1.0
@export var position_tween_len : float = 1.0
@export var prop : String = "position:y"
@export var one_shot : bool = false
@export var relative : bool = false
@export var bounce : bool = false

func _ready() -> void:
	await get_tree().create_timer(GameManager.rng.randf_range(0.0, 1.0)).timeout

	var tween : Tween = create_tween()
	if relative:
		tween.tween_property(node, prop, position_tween_dist, position_tween_len).as_relative()
	else:
		tween.tween_property(node, prop, position_tween_dist, position_tween_len)

	if bounce:
		if relative:
			tween.tween_property(node, prop, -position_tween_dist, position_tween_len).as_relative()
		else:
			tween.tween_property(node, prop, -position_tween_dist, position_tween_len)

	if one_shot:
		tween.set_loops(1)
	else:
		tween.set_loops()
