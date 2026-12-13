extends Area2D
var ACCELERATIONm: float= -9.8
var start_y: float
var height: int= 100
@export var timem: float = 0.5
@export var toptime: float = 3
var player: Node2D = null
var clickable:bool= false
var mouse_in: bool = false
@onready var bonk = $"../bonk"
var hittable:bool =false


func _flychance()-> bool:
	var random: int = randi_range(0,1)
	return random ==1

func _flying():
	var tween = create_tween()
	tween.tween_property(self,"position:y", start_y-height,timem)
	await tween.finished

func _falling():
	var tween = create_tween()
	tween.tween_property(self,"position:y",start_y,timem)
	await tween.finished 

func _molelife():
	while true:
		await get_tree().create_timer(randf_range(0.5,2.0)).timeout
		if _flychance() == true:
			hittable=true
			await _flying()
			await get_tree().create_timer(toptime).timeout
			await _falling()
			hittable =false

func _ready():
	start_y=position.y
	_molelife()

func _process(_delta:float)-> void:
	if clickable and Input.is_action_just_pressed("click") and hittable:
		bonk.play()
		get_tree().current_scene.add_score()
		

func _on_mouse_entered() -> void:
		clickable = true

func _on_mouse_exited() -> void:
	clickable = false
