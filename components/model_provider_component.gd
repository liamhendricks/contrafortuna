extends Node3D
class_name ModelProviderComponent

@onready var projectile_launch_point : Node3D = $Projectile

@export var model : Node3D
@export var animation_provider_component : AnimationProviderComponent
@export var hand_r_attachment : BoneAttachment3D
@export var chest_attachment : BoneAttachment3D
@export var run_particles : GPUParticles3D
@export var jump_particles : GPUParticles3D

func tween_model_flip_rotation(loops : int = 1, length : float = 0.75, deg : String = "x") -> void:
	var tween : Tween = create_tween().set_loops()
	tween.tween_property(model, "rotation_degrees:%s" % deg, -360.0, length).from(0.0)
	tween.set_loops(loops)
