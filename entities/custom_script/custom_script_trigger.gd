@tool
extends WorldEntity
class_name CustomScriptTrigger

@export var script_name : String
@export var executed : bool = false

var script_instance : CustomScript

func _ready() -> void:
	add_to_group(GameManager.CUSTOM_SCRIPT_GROUP)

func post_load() -> void:
	super()
	if !executed:
		var script : GDScript = load(CustomScriptManager.scripts[script_name])
		script_instance = script.new()
		script_instance.script_executed.connect(_on_script_executed)

func _on_script_executed(success : bool) -> void:
	executed = success
	if executed:
		SignalBus.custom_script_executed.emit(self)
		enabled = false
		queue_free()

func _func_godot_build_complete() -> void:
	save_id = "%s_%d_%d_%d" % ["CustomScriptTrigger", transform.origin.x, transform.origin.y, transform.origin.z]
