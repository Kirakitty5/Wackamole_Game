extends Node
var bodyguard_should_disappear: bool = false
var saved_position: Vector2
var has_saved_position: bool=false

func save_player_position(position: Vector2):
	saved_position = position
	has_saved_position = true
signal bodyguard_disappear
