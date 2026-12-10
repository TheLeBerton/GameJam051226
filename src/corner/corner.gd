@tool
extends StaticBody2D
class_name Corner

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

# Longueur d'un côté de l'angle droit du triangle (en pixels)
func get_leg_length() -> float:
	var size = _screen_size()
	return minf(size.x, size.y) * size_ratio

func _points() -> PackedVector2Array:
	var maxsize = get_leg_length()
	return [Vector2.ZERO, Vector2(maxsize, 0), Vector2(0, maxsize)]
	
func _rebuild():
	var maxsize := get_leg_length()
	$CollisionPolygon2D.polygon = _points()
	if has_node("Cannon") :
		var dir := Vector2(1, 1).normalized()
		$Cannon.position = Vector2(maxsize, maxsize) / 2.0 - (dir * 25.0)
		$Cannon.rotation = PI / 4
	queue_redraw()
	
func _draw():
	draw_colored_polygon(_points(), color)
	
