class_name State extends Resource

@export var state_name : String = ""

var character : Character
var machine : StateMachine
var state_controller : StateController

func input(_event: InputEvent) -> void:
	pass

func process(_delta : float) -> void:
	pass

func physics_process(_delta : float) -> void:
	pass

func enter(_data : Dictionary = {}) -> void:
	pass

func exit() -> void:
	pass

func set_anim(key : String, value : Variant) -> void:
	character.model_provider_component.animation_provider_component.set_anim_param(key, value)

func get_anim(key : String) -> Variant:
	return character.model_provider_component.animation_provider_component.get_anim_value(key)

func get_log_info() -> String:
	return "state = %s" % state_name
