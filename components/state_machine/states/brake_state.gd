extends MoveState
class_name BrakeState

@export var brake_time : float = 0.4
@export var jump_height_mult : float = 1.5

var brake_timer : float = 0.0
var locked_dir : Vector3

func enter(data : Dictionary = {}) -> void:
	super(data)
	brake_timer = brake_time
	var ib : InputBucket = state_controller.get_input_bucket()
	var id : Vector2 = ib.input_direction.normalized()
	locked_dir = Vector3(id.x, 0.0, id.y)
	set_anim("walk_blend/blend_amount", STOP_BLEND)
	character.movement_component.rotation_lock(true)

func exit() -> void:
	character.movement_component.rotation_lock(false)

func process(delta : float) -> void:
	brake_timer -= delta

func physics_process(_delta : float) -> void:
	var ib : InputBucket = state_controller.get_input_bucket()
	var wval : Variant = get_anim("walk_blend/blend_amount")
	var wblend : float = wval
	set_anim("walk_blend/blend_amount", lerp(wblend, IDLE_BLEND, ANIM_BLEND_WEIGHT / 2.0))

	if brake_timer < brake_time / 2.0:
		character.movement_component.rotation_lock(false)

	if brake_timer < 0.0:
		if ib.actions.has(InputBucket.MOVES.MOVING):
			machine.transition("run")
			return
		else:
			machine.transition("idle")
			return

	if ib.actions.has(InputBucket.MOVES.JUMPING) && can_jump():
		machine.transition("backflip", {"dir": locked_dir})
		return

func can_jump() -> bool:
	return character.character_data.can_jump()
