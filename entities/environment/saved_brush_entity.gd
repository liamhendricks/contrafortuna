extends AnimatableBody3D
class_name SavedBrushEntity

@export var save_id : String

func _ready() -> void:
	add_to_group(GameManager.GENERIC_ENTITY_GROUP)
	var sc : SaveComponent = SaveComponent.new()
	sc.node_to_save = self
	sc.name = "SaveComponent"
	add_child(sc)

func execute() -> void:
	pass
