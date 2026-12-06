@tool
extends StaticBody2D

@export_range(0.01, 1.0) var size_ratio := 0.3
@export var color := Color.GREEN

func _screen_size() -> Vector2:
	if Engine.is_editor_hint():
		return Vector2(
			ProjectSettings.get_setting("display/window/size/viewport_width"),
			ProjectSettings.get_setting("display/window/size/viewport_height"))
	return get_viewport().get_visible_rect().size
	
func _ready() -> void:
	_rebuild()

func _points() -> PackedVector2Array:
	var size = _screen_size()
	return [Vector2.ZERO, Vector2(size.x * size_ratio, 0), Vector2(0, size.y * size_ratio)]
	
func _rebuild():
	$CollisionPolygon2D.polygon = _points()
	queue_redraw()
	
func _draw():
	draw_colored_polygon(_points(), color)
