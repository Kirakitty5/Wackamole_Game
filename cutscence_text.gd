extends Control
@onready var ambience = $"../ambience"
@onready var dialogue= $Text

var lines =["It was a dark winter's night","You walk aimlessly until you find a strange looking building","Something compels you to go inside, but you're not really sure why..."]

func _ready():
	ambience.play()
	play_cutscene()
	
func play_cutscene():
	dialogue.visible= true
	for line in lines:
		dialogue.text = line
		dialogue.position.y+=15
		var fade_in = create_tween()
		fade_in.set_parallel(true)
		fade_in.tween_property(dialogue,"modulate:a",1.0,1.0)
		fade_in.tween_property(dialogue,"position:y",dialogue.position.y-15,1.0)
		await fade_in.finished
		await get_tree().create_timer(2.0).timeout
		var fade_out = create_tween()
		fade_out.tween_property(dialogue,"modulate:a",0.0,1.0)
		await fade_out.finished
		await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://assets/game.tscn")
	
