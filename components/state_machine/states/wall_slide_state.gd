extends MoveState
class_name WallSlideState

@export var wall_slide_time : float = 0.5
@export var max_velocity_to_fall : float = -4.0

var wall_slide_timer : float = 0.0
var wall_point : Vector3 = Vector3.ZERO
var blend_dot : float = 0.0

func enter(data : Dictionary = {}) -> void:
	super(data)
	wall_slide_timer = wall_slide_time
	character.character_data.active_slide = false
	set_anim("position/transition_request", "wall")
	wall_point = character.raycast_component.get_top_collision_point()
	blend_dot = _calculate_slide_dot()
	set_anim("wall_slide/blend_position", lerp(0.0, blend_dot, ANIM_BLEND_WEIGHT))

func physics_process(delta : float) -> void:
	wall_slide_timer -= delta
	_handle_slide_dir()
	var ib : InputBucket = state_controller.get_input_bucket()
	var colliding : bool = character.raycast_component.any_top_colliding()

	if ib.actions.has(InputBucket.MOVES.JUST_JUMPED) && character.velocity.y > max_velocity_to_fall:
		if colliding:
			machine.transition("wall_kick")
			return

	if character.is_on_floor():
		machine.transition("idle", {"land": true})
		return

	if !colliding || wall_slide_timer < 0.0:
		machine.transition("fall")
		return

func _calculate_slide_dot() -> float:
	var fw : Vector3 = character.model_provider_component.global_basis.z
	fw.y = 0
	fw = fw.normalized()
	var diff : Vector3 = wall_point - character.global_transform.origin
	diff = diff.normalized()
	return fw.cross(diff).dot(Vector3.UP)

func _handle_slide_dir() -> void:
	blend_dot = _calculate_slide_dot()
	var val : float = get_anim("wall_slide/blend_position")
	var blend : float = lerp(val, blend_dot, ANIM_BLEND_WEIGHT)
	set_anim("wall_slide/blend_position", blend)
