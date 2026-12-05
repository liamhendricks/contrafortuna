extends SaveData
class_name CharacterData

@export var total_jumps : int = 2
@export var total_bursts : int = 1
@export var total_shields : int = 1
@export var burst_time : float = 0.75
@export var shield_time : float = 1.5
@export var cname : String
@export var position : Vector3 = Vector3.ZERO
@export var combat_data : CombatData

var character : Character
var active_jump : int = 0
var active_burst : int = 0
var active_shield : int = 0
var active_slide : bool = false
var active_wall_shape : int = -1

func init(_character : Character) -> void:
	character = _character
	character.burst_timer.wait_time = burst_time
	character.shield_timer.wait_time = shield_time
	if position != Vector3.ZERO:
		character.movement_component.set_location(position)

func can_jump() -> bool:
	return active_jump < total_jumps

func can_shield() -> bool:
	return character.shield_timer.is_stopped() && active_shield < total_shields

func can_burst() -> bool:
	return character.burst_timer.is_stopped() && active_burst < total_bursts

func start_burst_timer() -> void:
	character.burst_timer.start()

func start_shield_timer() -> void:
	character.shield_timer.start()

func can_slide() -> bool:
	return active_slide

func to_save() -> Dictionary:
	if character != null:
		position = character.global_position
	return {
		"total_jumps": total_jumps,
		"total_bursts": total_bursts,
		"burst_time": burst_time,
		"cname": cname,
		"position": GameManager.v_to_dict(position),
		"combat_data": combat_data.to_save(),
	}

func to_load(data : Dictionary) -> void:
	total_jumps = data["total_jumps"]
	total_bursts = data["total_bursts"]
	burst_time = data["burst_time"]
	cname = data["cname"]
	combat_data = CombatData.new()
	var cd : Dictionary = data["combat_data"]
	combat_data.to_load(cd)
	var dp : Dictionary = data["position"]
	position = GameManager.dict_to_v(dp)
