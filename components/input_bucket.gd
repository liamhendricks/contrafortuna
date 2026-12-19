class_name InputBucket extends RefCounted

const BASE_INTENSITY : float = 0.0
const MAX_JUMP_INTENSITY : float = 12.0
const MAX_BURST_INTENSITY : float = 1.0
enum MOVES {
	IDLING,
	MOVING,
	JUMPING,
	BURSTING,
	JUST_JUMPED,
	JUST_BURSTED,
	DUCKING,
	SHIELDING,
	JUST_SHIELDED,
	JUST_ATTACKED,
}

var actions : Array[MOVES]
var input_direction : Vector2
var move_direction : Vector3
var jump_intensity : float = BASE_INTENSITY
var burst_intensity : float = BASE_INTENSITY
var movement_intensity : float = BASE_INTENSITY
var should_drag : bool = false
