extends SaveData
class_name CharacterData

@export var total_jumps : int = 2
@export var total_bursts : int = 1
@export var burst_time : float = 0.75
@export var cname : String
@export var position : Vector3 = Vector3.ZERO

var active_jump : int = 0
var active_burst : int = 0
var active_slide : bool = false
var burst_timer : Timer

func init(character : Character) -> void:
	burst_timer = Timer.new()
	burst_timer.wait_time = burst_time
	burst_timer.autostart = false
	burst_timer.one_shot = true
	character.add_child(burst_timer)
	if position != Vector3.ZERO:
		character.movement_component.set_location(position)
	else:
		position = character.global_position

func can_jump() -> bool:
	return active_jump < total_jumps

func can_burst() -> bool:
	return burst_timer.is_stopped() && active_burst < total_bursts

func start_burst_timer() -> void:
	burst_timer.start()

func can_slide() -> bool:
	return active_slide

func to_save() -> Dictionary:
	return {
		"total_jumps": total_jumps,
		"total_bursts": total_bursts,
		"burst_time": burst_time,
		"cname": cname,
		"position": GameManager.v_to_dict(position),
	}

func to_load(data : Dictionary) -> void:
	total_jumps = data["total_jumps"]
	total_bursts = data["total_bursts"]
	burst_time = data["burst_time"]
	cname = data["cname"]
	var dp : Dictionary = data["position"]
	position = GameManager.dict_to_v(dp)
