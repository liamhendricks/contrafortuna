extends Node
class_name CombatComponent

@export var character : Character
@export var state_machine : StateMachine

func calculate_damage(attacker : CombatData) -> void:
	character.character_data.combat_data.health -= attacker.damage
	SignalBus.character_damaged.emit(character)
	if character.character_data.combat_data.health <= 0:
		die()

func die() -> void:
	state_machine.transition("death")
	SignalBus.character_died.emit(character)
