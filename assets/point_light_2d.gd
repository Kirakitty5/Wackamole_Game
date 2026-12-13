extends PointLight2D

@export var brightness: float = 1.5

func _ready():
	flicker()

func flicker():
	while true:
		energy = brightness
		await get_tree().create_timer(randf_range(0.1, 0.5)).timeout
		energy = 0.0
		await get_tree().create_timer(randf_range(0.5, 1.5)).timeout
