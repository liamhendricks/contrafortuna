extends Node

signal state_transition(from : State, to : State)
signal level_entered(level : Level)
signal portal_entered(from : Portal, to : Portal)
signal gatherable_collected(data : GatherableData)
