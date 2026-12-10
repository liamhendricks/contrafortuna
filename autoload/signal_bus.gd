extends Node

signal state_transition(from : State, to : State)
signal level_entered(level : Level)
signal portal_entered(from : Portal, to : Portal)
signal gatherable_collected(data : GatherableData)
signal ability_collected(data : CharacterData)
signal character_damaged(character : Character)
signal character_died(character : Character)
