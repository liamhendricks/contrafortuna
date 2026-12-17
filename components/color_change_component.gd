extends Node
class_name ColorChangeComponent

@export var meshes : Array[MeshInstance3D]
@export var material_idx : int = 0
@export var color : Color
@export var loops : int = 1
@export var time : float = 0.2

func start() -> void:
	for meshi : MeshInstance3D in meshes:
		var m : StandardMaterial3D = meshi.get_active_material(material_idx).duplicate(true)
		meshi.set_surface_override_material(material_idx, m)
		var t : Tween = create_tween()
		t.tween_property(m, "albedo_color", color, time)
		t.parallel().tween_property(m, "emission", color, time)
		t.finished.connect(_done_flashing.bind(meshi))

func _done_flashing(mesh_instance : MeshInstance3D) -> void:
	var m : StandardMaterial3D = mesh_instance.get_active_material(material_idx)
	var t : Tween = create_tween()
	t.tween_property(mesh_instance.get_surface_override_material(material_idx), "albedo_color", m.albedo_color, time)
	t.parallel().tween_property(mesh_instance.get_surface_override_material(material_idx), "emission", m.emission, time)
	await t.finished
	mesh_instance.set_surface_override_material(material_idx, null)
