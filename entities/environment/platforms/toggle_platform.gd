extends SavedBrushEntity
class_name TogglePlatform

@export var move_to : Vector3i
@export var move_time : float
@export var toggled : bool = false

func post_load() -> void:
	if toggled:
		position += Vector3(move_to)

func execute() -> void:
	if toggled:
		return

	var tween : Tween = create_tween()
	tween.tween_property(self, "position", Vector3(move_to), move_time).as_relative()
	toggled = true

func _func_godot_build_complete() -> void:
	save_id = "%s_%d_%d_%d" % ["TogglePlatform", transform.origin.x, transform.origin.y, transform.origin.z]
