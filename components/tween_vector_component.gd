extends TweenComponent
class_name TweenVectorComponent

@export var prop_x : bool = false
@export var prop_y : bool = false
@export var prop_z : bool = false

func start() -> void:
	var svec : Vector3 = Vector3(0.0, 0.0, 0.0)
	var evec : Vector3 = Vector3(0.0, 0.0, 0.0)


	var _end : float = -prop_start
	if prop_end != 0.0:
		_end = prop_end

	if prop_x:
		svec.x = prop_start
		evec.x = _end
	if prop_y:
		svec.y = prop_start
		evec.y = _end
	if prop_z:
		svec.z = prop_start
		evec.z = _end

	var tween : Tween = create_tween()
	if relative:
		tween.tween_property(node, prop, svec, prop_len).as_relative()
	else:
		tween.tween_property(node, prop, svec, prop_len)

	if bounce:
		if relative:
			tween.tween_property(node, prop, evec, prop_len).as_relative()
		else:
			tween.tween_property(node, prop, evec, prop_len)

	if one_shot:
		tween.set_loops(1)
	else:
		tween.set_loops()
