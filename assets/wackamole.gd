
extends Node2D
@onready var music =$".//music"
var score: int = 0
@onready var scorelabel: Label= $CanvasGroup/scorelabel
@onready var ping = $".//success"
func update_score()-> void:
	scorelabel.text= "Score: "+ str(score)


func _ready()-> void:
	music.play()
	update_score()

func add_score()-> void:
	score+=100
	if score>= 3000 and not gamemanager.bodyguard_should_disappear:
		ping.play()
		gamemanager.bodyguard_should_disappear = true
		gamemanager.bodyguard_disappear.emit()
	update_score()
func _process(_delta: float)-> void:
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://assets/game.tscn")
