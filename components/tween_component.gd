extends Node
class_name TweenComponent

@export var node : Node3D
@export var position_tween_dist : float = 1.0
@export var position_tween_len : float = 1.0

func _ready() -> void:
	var tween : Tween = create_tween()
	tween.tween_property(node, "position:y", position_tween_dist, position_tween_len).as_relative()
	tween.tween_property(node, "position:y", -position_tween_dist, position_tween_len).as_relative()
	tween.set_loops()
