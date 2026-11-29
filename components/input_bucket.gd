class_name InputBucket extends RefCounted

const BASE_INTENSITY : float = 0.0
const MAX_INTENSITY : float = 12.0

enum MOVES {IDLING, MOVING, JUMPING, BURSTING, JUST_JUMPED, JUST_BURSTED, DUCKING}

var actions : Array[MOVES]
var input_direction : Vector2
var move_direction : Vector3
var intensity : float = BASE_INTENSITY
