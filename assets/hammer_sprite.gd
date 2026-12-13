extends Sprite2D
var hammer_tween: Tween 
func _ready()-> void:
	Input.mouse_mode= Input.MOUSE_MODE_HIDDEN
	
func _process(_delta: float)-> void:
	global_position = get_global_mouse_position()
	if Input.is_action_just_pressed("click"):
		if hammer_tween!=null and hammer_tween.is_running():
			hammer_tween.kill()
		hammer_tween= create_tween()
		hammer_tween.tween_property(self,"rotation_degrees",35,0.1)
		hammer_tween.tween_property(self,"rotation_degrees",-45,0.2)
		hammer_tween.tween_property(self,"rotation_degrees",0,0.2)
		
			
	


	
