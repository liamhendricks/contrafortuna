extends MoveState
class_name ThrowState

@export var air_bump_height : float = 1.0
@export var end_blend : float = 0.4

func enter(data : Dictionary = {}) -> void:
	super(data)
	set_anim("swing/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
	set_anim("throw/blend_amount", 1.0)
	character.movement_component.should_drag(true)
	if !character.is_on_floor():
		character.movement_component.jump(air_bump_height)

	character.model_provider_component.animation_provider_component.advance_anim()
	character.equipment_component.active_weapon.attack("throw")

func exit() -> void:
	character.movement_component.should_drag(false)

func physics_process(_delta : float) -> void:
	var active : bool = get_anim("swing/active")
	if active:
		return

	var bval : Variant = get_anim("throw/blend_amount")
	var wblend : float = bval
	set_anim("throw/blend_amount", lerp(wblend, THROW_BLEND, ANIM_BLEND_WEIGHT))
	set_anim("walk_blend/blend_amount", IDLE_BLEND)
	if wblend < end_blend:
		set_anim("throw/blend_amount", THROW_BLEND)
		if !character.equipment_component.active_weapon.active:
			if character.is_on_floor():
				machine.transition("idle")
				return
			else:
				machine.transition("fall")
				return
		else:
			machine.transition("float")
			return
