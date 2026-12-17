extends Area3D
class_name Hurtbox

signal hurtbox_damaged()

@export var character : Character

func _ready() -> void:
	if character == null || character.state_machine == null:
		return
 
	self.hurtbox_damaged.connect(character.state_machine._handle_outside_transition.bind("", {}))

func handle_collision(hb : Hitbox) -> void:
	hurtbox_damaged.emit()
	character.combat_component.calculate_damage(hb.character.character_data.combat_data)

func handle_environment_damage() -> void:
	hurtbox_damaged.emit()
	character.combat_component.die()
