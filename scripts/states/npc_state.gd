class_name NPCState
extends Node

enum State {Base, Curious, Search, Find, Deactivate}

signal transition_requested(from: NPCState, to: State)

@export var state: State
@export var npc : NPC

func enter() -> void:
	pass
	
func exit() -> void:
	pass

func on_tick(_delta : float) -> void:
	pass
