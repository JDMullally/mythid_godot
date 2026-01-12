extends CharacterBody2D
class_name Player

const SPEED : int = 150
var input_vector : Vector2 = Vector2.ZERO
@onready var label: Label = %Label

func _ready() -> void:
	Global.set_player_text.connect(change_text)
	change_text("")
	
func change_text(text_string : String):
	label.text = text_string

func move_player(_delta : float):
	input_vector = Vector2(
		Input.get_action_strength("right") - Input.get_action_strength("left"),
		Input.get_action_strength("down") - Input.get_action_strength("up")
	).normalized()
	
	velocity = input_vector * SPEED
	move_and_slide()

func _physics_process(_delta: float) -> void:
	move_player(_delta)
