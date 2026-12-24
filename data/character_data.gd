extends SaveData
class_name CharacterData

enum PHASES {NONE, RED, GREEN, BLUE}

@export var total_jumps : int = 2
@export var total_bursts : int = 1
@export var total_shields : int = 1
@export var burst_time : float = 0.75
@export var shield_time : float = 1.5
@export var speed : float = 15.0
@export var cname : String
@export var dead : bool
@export var position : Vector3 = Vector3.ZERO
@export var combat_data : CombatData
@export var gatherable_data : Dictionary[String, GatherableData]
@export var available_equipment : Array[EquipmentData]
@export var equipped_weapon : String
@export var current_phase : PHASES = PHASES.NONE
@export var message_info : String
@export var set_position : bool = false

var character : Character
var active_jump : int = 0
var active_burst : int = 0
var active_shield : int = 0
var active_slide : bool = false
var active_wall_shape : int = -1
var active_wall_normal : Vector3

func init(_character : Character) -> void:
	character = _character
	character.burst_timer.wait_time = burst_time
	character.shield_timer.wait_time = shield_time
	set_phase(current_phase)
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

func add_gatherable_value(data : GatherableData) -> void:
	if data.gatherable_name not in gatherable_data:
		gatherable_data[data.gatherable_name] = data
	else:
		gatherable_data[data.gatherable_name].value += data.value

func add_ability_value(data : CharacterData) -> void:
	total_bursts += data.total_bursts
	total_jumps += data.total_jumps
	total_shields += data.total_shields
	speed += data.speed

func has_equipment_of_name(n : String) -> bool:
	for ed : EquipmentData in available_equipment:
		if ed.equipment_name == n:
			return true

	return false

func add_equipment_value(data : EquipmentData) -> void:
	if !has_equipment_of_name(data.equipment_name):
		available_equipment.append(data)

func set_phase(phase : PHASES) -> void:
	current_phase = phase
	match(phase):
		CharacterData.PHASES.NONE:
			character.set_collision_layer_value(10, true)
			character.set_collision_layer_value(11, true)
			character.set_collision_layer_value(12, true)
			character.set_collision_mask_value(10, true)
			character.set_collision_mask_value(11, true)
			character.set_collision_mask_value(12, true)
		CharacterData.PHASES.RED:
			character.set_collision_layer_value(10, false)
			character.set_collision_layer_value(11, true)
			character.set_collision_layer_value(12, true)
			character.set_collision_mask_value(10, false)
			character.set_collision_mask_value(11, true)
			character.set_collision_mask_value(12, true)
		CharacterData.PHASES.GREEN:
			character.set_collision_layer_value(10, true)
			character.set_collision_layer_value(11, false)
			character.set_collision_layer_value(12, true)
			character.set_collision_mask_value(10, true)
			character.set_collision_mask_value(11, false)
			character.set_collision_mask_value(12, true)
		CharacterData.PHASES.BLUE:
			character.set_collision_layer_value(10, true)
			character.set_collision_layer_value(11, true)
			character.set_collision_layer_value(12, false)
			character.set_collision_mask_value(10, true)
			character.set_collision_mask_value(11, true)
			character.set_collision_mask_value(12, false)

func reset_actives() -> void:
	character.character_data.active_wall_shape = -1
	character.character_data.active_wall_normal = Vector3.ZERO
	character.character_data.active_jump = 0
	character.character_data.active_burst = 0
	character.character_data.active_shield = 0
	character.character_data.active_slide = true

func to_save() -> Dictionary:
	if character != null && set_position:
		position = character.global_position

	var gdata : Dictionary = {}
	for k : String in gatherable_data.keys():
		var d : GatherableData = gatherable_data[k]
		gdata[k] = d.to_save()

	var edata : Array = []
	for ed : EquipmentData in available_equipment:
		edata.append(ed.to_save())

	var data : Dictionary = {
		"total_jumps": total_jumps,
		"total_bursts": total_bursts,
		"burst_time": burst_time,
		"cname": cname,
		"dead": dead,
		"position": GameManager.v_to_dict(position),
		"combat_data": combat_data.to_save(),
		"gatherable_data": gdata,
		"available_equipment": edata,
		"speed": speed,
		"equipped_weapon": equipped_weapon,
		"current_phase": current_phase,
		"set_position": set_position,
	}

	return data

func to_load(data : Dictionary) -> void:
	set_position = data["set_position"]
	equipped_weapon = data["equipped_weapon"]
	total_jumps = data["total_jumps"]
	total_bursts = data["total_bursts"]
	burst_time = data["burst_time"]
	current_phase = data["current_phase"]
	cname = data["cname"]
	dead = data["dead"]
	speed = data["speed"]
	combat_data = CombatData.new()
	var cd : Dictionary = data["combat_data"]
	combat_data.to_load(cd)
	var dp : Dictionary = data["position"]
	position = GameManager.dict_to_v(dp)
	gatherable_data.clear()

	for k : String in data["gatherable_data"]:
		var gd : GatherableData = GatherableData.new()
		var d : Dictionary = data["gatherable_data"][k]
		gd.to_load(d)
		gatherable_data[k] = gd

	for dd : Dictionary in data["available_equipment"]:
		var ed : EquipmentData = EquipmentData.new()
		ed.to_load(dd)
		available_equipment.append(ed)

func get_message_info() -> String:
	return "ability unlocked: %s" % message_info
