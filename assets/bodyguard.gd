
extends CharacterBody2D
@onready var dialogue_player=get_node("../ui/dialogue")
@onready var talk = $"../man_talking"
var player : Node2D=null
var chat_zone: bool = false

func remove_bodyguard()-> void:
	hide()
	var collision = get_node_or_null("CollisionShape2D")
	if collision !=null:
		collision.set_deferred("disabled",true)

func _ready()-> void:
	gamemanager.bodyguard_disappear.connect(remove_bodyguard)
	if gamemanager.bodyguard_should_disappear:
		remove_bodyguard()

	

func _on_chat_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		chat_zone = true


func _on_chat_detection_body_exited(body:Node2D)-> void:
	if body==player:
		player=null
		chat_zone = false
func _process(_delta)->void:
	if chat_zone ==true and Input.is_action_just_pressed("interact"):
		talk.play()
		dialogue_player.start()
		
	
