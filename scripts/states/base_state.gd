extends NPCState
class_name BaseState

@onready var far_radius: Area2D = %FarRadius
@onready var line_of_sight: Area2D = %LineOfSight
@onready var area_trackers: Node2D = %AreaTrackers

var points : Array[Vector2] = []
var index : int = 0
#var next_point : Vector2 = Vector2.ZERO

func enter() -> void:
	choose_next_point()

func choose_next_point() -> void:
	if len(points) == 0:
		points = npc.points
	else:
		npc.nav_agent.target_position = points[index]
		index = (index + 1) % len(points)

func on_tick(_delta : float):
	check_for_player()
	move(_delta)

func check_for_player():
	if len(npc.elements_in_line_of_sight) > 0:
		transition_requested.emit(self, State.Find)
	elif len(npc.elements_in_far_radius) > 0 and !npc.player_sneaking():
		npc.save_player_position()
		transition_requested.emit(self, State.Curious)
	else:
		return

func move(_delta : float):
	if npc.nav_agent.is_navigation_finished() or npc.global_position.distance_to(npc.nav_agent.target_position) <= 1.0:
		choose_next_point()
		return

	var next_point : Vector2 = npc.nav_agent.get_next_path_position()
	var direction : Vector2 = next_point - npc.global_position
	area_trackers.look_at(next_point)
	npc.velocity = direction.normalized() * npc.speed
	npc.move_and_slide()
