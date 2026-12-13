extends Control
@export_file("*.json") var d_file
var dialogue = []
var current_index = -1
func _ready():
	hide()

func load_dialogue():
	var file =FileAccess.open("res://dialogue/converted.json", FileAccess.READ)
	var contents= JSON.parse_string(file.get_as_text())
	
	return contents
func next_line():
	current_index +=1
	if current_index >= len(dialogue):
		hide()
	else:
		$NinePatchRect/Name.text  = dialogue[current_index]["Name"]
		$NinePatchRect/Text.text= dialogue[current_index]["Text"]
		return 
		
func _input(event):
	if event.is_action_pressed("ui_accept"):
		print(len(dialogue))
		print(current_index)
		next_line()
		
func start():
	show()
	dialogue = load_dialogue()
	current_index =-1
	next_line()
	
