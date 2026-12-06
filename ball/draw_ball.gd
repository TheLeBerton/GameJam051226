extends Sprite2D

@export var radius := 10.0
@export var color := Color.BLACK

# Called when the node enters the scene tree for the first time.

func _draw() -> void:
	draw_circle(Vector2(150, 200), radius, color)
	pass
func _ready() -> void:
	pass
