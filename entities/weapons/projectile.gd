extends CharacterBody3D
class_name Projectile

signal projectile_collision()
signal projectile_finished()

@export var hitbox : Hitbox
@export var particles : GPUParticles3D
@export var speed : float = 50.0
@export var accel : float = 50.0
@export var gravity : float = 5.0
@export var tweens : Array[TweenComponent]

var character : Character
var model : Node3D
var dir : Vector3
var homing : bool = false

func _ready() -> void:
	dir = basis.z
	projectile_collision.connect(_on_collision)

func init(_from : Character, _model : Node3D) -> void:
	model = _model
	character = _from
	basis = _from.model_provider_component.basis * -1
	dir = -_from.model_provider_component.basis.z
	add_collision_exception_with(_from)
	hitbox.add_exception(_from.hurtbox)
	add_child(model)
	for tween : TweenComponent in tweens:
		tween.node = model
		tween.start()

func _physics_process(delta: float) -> void:
	if homing:
		set_character_dir()
		if character.global_transform.origin.distance_to(global_transform.origin) < 3.0:
			set_physics_process(false)
			_on_finished()
			return

	var vertical_velocity : float = velocity.y
	var horizontal_velocity : Vector3 = velocity
	velocity.y = vertical_velocity - gravity * delta
	horizontal_velocity = horizontal_velocity.move_toward(dir * speed, accel * delta)
	velocity = horizontal_velocity
	move_and_slide()

	if !homing:
		var coll : KinematicCollision3D = get_last_slide_collision()
		if coll != null:
			projectile_collision.emit()

func _on_collision() -> void:
	SignalBus.projectile_collision.emit(self)
	homing = true
	velocity = Vector3.ZERO
	velocity.y = sqrt(2.0 * gravity * 10.0)
	speed /= 10.0
	accel *= 2
	set_character_dir()

func _on_finished() -> void:
	projectile_finished.emit()
	queue_free()

func set_character_dir() -> void:
	dir = character.global_transform.origin - global_transform.origin

func get_log_info() -> String:
	return "dir = %v" % dir
