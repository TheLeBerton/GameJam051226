@tool
extends CollisionPolygon2D

@export var color := Color.DARK_GOLDENROD:
	set(value):
		color = value
		queue_redraw()

func _draw() -> void:
	draw_colored_polygon(polygon, color)
