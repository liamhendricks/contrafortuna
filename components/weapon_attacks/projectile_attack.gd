extends WeaponAttack
class_name ProjectileAttack

signal attack_finished()

@export var projectile_scene : PackedScene
@export var reset_time : float = 6.0

var reset_timer : Timer
var projectile : Projectile

func _ready() -> void:
	reset_timer = Timer.new()
	reset_timer.wait_time = reset_time
	reset_timer.autostart = false
	reset_timer.one_shot = true
	reset_timer.timeout.connect(_on_reset_timeout)
	add_child(reset_timer)

func on_weapon_attack() -> void:
	reset_timer.start()
	projectile = projectile_scene.instantiate()
	GameManager.current_level.add_child(projectile)
	projectile.global_position = weapon.character.model_provider_component.projectile_launch_point.global_position
	projectile.init(weapon.character, weapon.weapon_model.instantiate() as Node3D)
	projectile.projectile_collision.connect(_on_projectile_collision)
	projectile.projectile_finished.connect(_on_projectile_finished)

func _on_projectile_collision() -> void:
	projectile.rotate_object_local(Vector3(0,0,-1), deg_to_rad(90))

func _on_projectile_finished() -> void:
	attack_finished.emit()
	if projectile == null || !projectile.is_inside_tree() || !is_instance_valid(projectile):
		return

	projectile.queue_free()

func _on_reset_timeout() -> void:
	_on_projectile_finished()
