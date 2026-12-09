@tool
extends WorldEntity
class_name Gatherable

@export var gatherable_data : GatherableData

func _func_godot_apply_properties(properties : Dictionary) -> void:
	super(properties)
	gatherable_data.value = properties.get("value", gatherable_data.value)

func _on_body_entered(_body : Node3D) -> void:
	enabled = false
	SignalBus.gatherable_collected.emit(gatherable_data)
	queue_free()
