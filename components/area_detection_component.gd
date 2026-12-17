extends Node
class_name AreaDetectionComponent

@export var area_3D : Area3D

var interactions : Dictionary[int, InteractableArea]
var closest_interaction : InteractableArea

func _ready() -> void:
	interactions.clear()
	area_3D.area_entered.connect(_on_area_entered)
	area_3D.area_exited.connect(_on_area_exited)

func _on_area_entered(area : Area3D) -> void:
	if area is not InteractableArea:
		return

	interactions[area.get_rid().get_id()] = area

func _on_area_exited(area : Area3D) -> void:
	if area is not InteractableArea:
		return

	var rid : int = area.get_rid().get_id()
	if rid not in interactions:
		return

	interactions.erase(rid)

func _process(_delta : float) -> void:
	if interactions.is_empty():
		return

	closest_interaction = get_closest_interaction(area_3D.global_position)

func get_closest_interaction(from : Vector3) -> InteractableArea:
	var closest : Area3D = null
	var closest_dist : float = 1000.0
	for k : int in interactions.keys():
		var area : InteractableArea = interactions[k]
		var dist_sq : float = from.distance_squared_to(area.global_transform.origin)
		if dist_sq < closest_dist:
			closest = area
			closest_dist = dist_sq

	return closest
