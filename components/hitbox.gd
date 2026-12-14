extends Area3D
class_name Hitbox

var character : Character

var exceptions : Dictionary[int, bool] = {}
var hit_targets : Dictionary[int, bool] = {}
var active : bool = false

func _ready() -> void:
	exceptions.clear()
	hit_targets.clear()

func add_exception(hb : Hurtbox) -> void:
	exceptions[hb.get_rid().get_id()] = true

func activate() -> void:
	hit_targets.clear()
	active = true

func deactivate() -> void:
	active = false

func _physics_process(_delta : float) -> void:
	if !active || !monitoring:
		return

	var areas : Array[Area3D] = get_overlapping_areas()
	for area : Area3D in areas:
		if area == null || !area.is_inside_tree():
			continue

		var rid : int = area.get_rid().get_id()
		if !is_instance_id_valid(rid) || rid in exceptions || rid in hit_targets:
			continue

		if area is not Hurtbox:
			continue

		var hb : Hurtbox = area
		handle_collision(hb)

func handle_collision(hb : Hurtbox) -> void:
	hit_targets[hb.get_rid().get_id()] = true
	hb.handle_collision(self)
