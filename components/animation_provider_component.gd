extends Node
class_name AnimationProviderComponent

@export var animation_tree : AnimationTree
@export var base_param_path : String = "parameters/"

var animation_player : AnimationPlayer

func _ready() -> void:
	animation_player = get_node(animation_tree.anim_player)

func set_anim_param(key : String, value : Variant) -> void:
	animation_tree.set(base_param_path + key, value)

func get_anim_value(key : String) -> Variant:
	return animation_tree.get(base_param_path + key)

func advance_anim() -> void:
	animation_player.advance(0.0)
