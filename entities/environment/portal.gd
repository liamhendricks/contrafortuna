@tool
extends Marker3D
class_name Portal

@export var save_id : String = ""
@export var portal_id : int = 0
@export var target_id : int = 1
@export var enabled : bool = true

var transporting : bool = false

func _on_portal_entered(body : Node3D) -> void:
	if !enabled:
		return

	if transporting:
		transporting = false
		return

	if body is not Character:
		return

	var character : Character = body
	var ports : Array[Node] = get_tree().get_nodes_in_group("portals")
	var target : Portal = null
	for n : Node in ports:
		if n is Portal:
			var port : Portal = n
			if port.portal_id == target_id:
				target = port
				break

	if target == null:
		return

	if !target.enabled:
		return

	SignalBus.portal_entered.emit(self, target)
	target.transporting = true
	character.movement_component.set_location(target.global_position)

func _on_portal_exited(_body : Node3D) -> void:
	transporting = false

func _func_godot_apply_properties(properties: Dictionary) -> void:
	portal_id = properties.get("portal_id", 0)
	target_id = properties.get("target_id", 1)
	enabled = properties.get("enabled", 0)
	save_id = properties.get("save_id", "")

func get_log_info() -> String:
	return "portal = %d" % portal_id
