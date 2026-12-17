extends Node
class_name TweenComponent

@export var node : Node3D
@export var prop_start : float = 1.0
@export var prop_end : float = 0.0
@export var prop_len : float = 1.0
@export var prop : String = "position:y"
@export var one_shot : bool = false
@export var relative : bool = false
@export var bounce : bool = false
@export var on_ready : bool = true

func _ready() -> void:
	await get_tree().create_timer(GameManager.rng.randf_range(0.0, 1.0)).timeout

	if on_ready:
		start()

func start() -> void:
	var _end : float = -prop_start
	if prop_end != 0.0:
		_end = prop_end

	var tween : Tween = create_tween()
	if relative:
		tween.tween_property(node, prop, prop_start, prop_len).as_relative()
	else:
		tween.tween_property(node, prop, prop_start, prop_len)

	if bounce:
		if relative:
			tween.tween_property(node, prop, _end, prop_len).as_relative()
		else:
			tween.tween_property(node, prop, _end, prop_len)

	if one_shot:
		tween.set_loops(1)
	else:
		tween.set_loops()
