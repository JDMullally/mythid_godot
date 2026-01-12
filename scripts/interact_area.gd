extends Area2D
class_name InteractArea

@export var message : String = "Press [E]"
@export var interact_hitbox : CollisionShape2D
var player_detected : bool = false

func _ready() -> void:
	self.body_entered.connect(player_entered)
	self.body_exited.connect(player_exited)
	

func player_entered(body : Node2D):
	if body is Player:
		player_detected = true
		Global.set_player_text.emit(message)

func player_exited(body : Node2D):
	if body is Player:
		player_detected = false
		Global.set_player_text.emit("")

func interact():
	Global.set_player_text.emit("Interact is working, overwrite me!")

func _unhandled_input(event: InputEvent) -> void:
	if player_detected:
		if event.is_action_pressed("interact"):
			interact()
			
