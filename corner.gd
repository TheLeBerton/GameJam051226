@tool
extends StaticBody2D

@export var size := 400.0
@export var color := Color.GREEN

func _ready() -> void:
	_rebuild()

func _points() -> PackedVector2Array:
	return [Vector2.ZERO, Vector2(size, 0), Vector2(0, size)]
	
func _rebuild():
	$CollisionPolygon2D.polygon = _points()
	queue_redraw()
	
func _draw():
	draw_colored_polygon(_points(), color)
