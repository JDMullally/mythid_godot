extends Node
class_name StateMachine

@export var npc : NPC
@export var initial_state: NPCState

var current_state : NPCState
var states := {}

func _ready() -> void:
	for child in get_children():
		if child is NPCState:
			states[child.state] = child
			child.transition_requested.connect(_on_transition_request)
	
	if initial_state:
		initial_state.enter()
		current_state = initial_state

func _physics_process(_delta: float) -> void:
	current_state.on_tick(_delta)
	
func _on_transition_request(from: NPCState, to: NPCState.State):
	if from != current_state:
		return
		
	var new_state: NPCState = states[to]
	if not new_state:
		print(to, " is not in ", states)
		return
		
	if current_state:
		current_state.exit()
		
	new_state.enter()
	current_state = new_state
