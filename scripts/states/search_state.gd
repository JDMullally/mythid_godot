extends NPCState
class_name SearchState

var timer : Timer
@onready var area_trackers: Node2D = %AreaTrackers
var tween : Tween
var origin_rotation : float

func enter() -> void:
	timer = Timer.new()
	timer.wait_time = 3.0
	timer.one_shot = true
	timer.timeout.connect(func(): transition_requested.emit(self, State.Base))
	add_child(timer)
	timer.start()
	play_wiggle()

func on_tick(_delta : float) -> void:
	check_for_player()

func exit() -> void:
	if tween and tween.is_running():
		tween.kill()
		area_trackers.rotation = origin_rotation
	

func play_wiggle() -> void:
	origin_rotation = area_trackers.rotation
	if tween and tween.is_running():
		tween.kill()
	
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)

	var angle : float = deg_to_rad(30.0)
	var step_time : float = 0.5

	tween.tween_property(area_trackers, "rotation", origin_rotation - angle, step_time)
	tween.tween_property(area_trackers, "rotation", origin_rotation + angle, 2 * step_time)
	tween.tween_property(area_trackers, "rotation", origin_rotation, step_time)

func check_for_player():
	if len(npc.elements_in_line_of_sight) > 0:
		transition_requested.emit(self, State.Find)
	elif len(npc.elements_in_far_radius) > 0 and !npc.player_sneaking():
		npc.save_player_position()
		transition_requested.emit(self, State.Curious)
	else:
		return
