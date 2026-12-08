@tool
extends Sprite2D

@export var radius := 14.0:
	set(value):
		radius = value
		queue_redraw()
@export var color := Color.BLACK:
	set(value):
		color = value
		queue_redraw()

# Called when the node enters the scene tree for the first time.

func _draw() -> void:
	draw_circle(Vector2.ZERO, radius, color)
