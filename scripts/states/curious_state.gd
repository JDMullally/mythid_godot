extends NPCState
class_name CuriousState

@onready var area_trackers: Node2D = %AreaTrackers
var wait_timer : Timer
var timer : Timer
var tween : Tween
func enter() -> void:
	area_trackers.look_at(npc.last_known_player_position)
	wait_timer = Timer.new()
	wait_timer.wait_time = 2.5
	wait_timer.one_shot = true
	add_child(wait_timer)
	wait_timer.start()
	
	
	timer = Timer.new()
	timer.wait_time = 0.5
	timer.one_shot = true
	add_child(timer)
	set_nav_agent_to_last_player_position()


func set_nav_agent_to_last_player_position():
	npc.nav_agent.target_position = npc.last_known_player_position

func check_for_player():
	if len(npc.elements_in_line_of_sight) > 0:
		transition_requested.emit(self, State.Find)
	elif len(npc.elements_in_far_radius) > 0 and !npc.player_sneaking():
		npc.save_player_position()
		set_nav_agent_to_last_player_position()
	else:
		return

func on_tick(_delta : float):
	if timer.is_stopped():
		timer.start()
		check_for_player()
	if wait_timer.is_stopped():
		move()

func move():
	if npc.nav_agent.is_navigation_finished() or npc.global_position.distance_to(npc.nav_agent.target_position) <= 1.0:
		transition_requested.emit(self, State.Search)
		return
	
	var next_point : Vector2 = npc.nav_agent.get_next_path_position()
	var direction : Vector2 = next_point - npc.global_position
	area_trackers.look_at(next_point)
	npc.velocity = direction.normalized() * npc.speed * .75
	npc.move_and_slide()
