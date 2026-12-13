extends CharacterBody2D
@export var dialogue_player: Control
var player:Node2D = null
var in_zone: bool = false

func _process(_delta:float)-> void:
	if in_zone and Input.is_action_just_pressed("interact"):
		gamemanager.save_player_position(player.global_position)
		get_tree().change_scene_to_file("res://assets/cranked_wackamole.tscn")
	



func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group("player"):
		player= body
		in_zone = true




func _on_area_2d_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body==player:
		player=null
		in_zone=false
