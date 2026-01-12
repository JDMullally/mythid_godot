extends CharacterBody2D
class_name NPC

@export var points : Array[Vector2] = []
@export var speed : float = 75.0

@onready var nav_agent: NavigationAgent2D = %NavAgent
var elements_in_far_radius : Array[Player] = []
var elements_in_line_of_sight : Array[Player] = []
var last_known_player_position : Vector2 = Vector2.ZERO

func _ready() -> void:
	pass

func player_sneaking() -> bool:
	return false

func save_player_position() -> void:
	for element in elements_in_far_radius:
		if element is Player:
			last_known_player_position = element.global_position
			return
	
	for element in elements_in_line_of_sight:
		if element is Player:
			last_known_player_position = element.global_position
			return

func _process(_delta: float) -> void:
	pass

func _on_far_radius_body_entered(body: Node2D) -> void:
	if body is Player:
		elements_in_far_radius.append(body)

func _on_far_radius_body_exited(body: Node2D) -> void:
	if body is Player and elements_in_far_radius.has(body):
		var index = elements_in_far_radius.find(body, 0)
		elements_in_far_radius.remove_at(index)

func _on_line_of_sight_body_entered(body: Node2D) -> void:
	if body is Player:
		elements_in_line_of_sight.append(body)

func _on_line_of_sight_body_exited(body: Node2D) -> void:
	if body is Player and elements_in_line_of_sight.has(body):
		var index = elements_in_line_of_sight.find(body, 0)
		elements_in_line_of_sight.remove_at(index)
