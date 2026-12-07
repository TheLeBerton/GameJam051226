@tool
extends Sprite2D

@export var color_ready := Color.GREEN
@export var color_not_ready := Color.RED


func _draw() -> void:
	var p := get_parent()
	var color = color_ready if p.is_bounce_ready else color_not_ready
	draw_ellipse(Vector2.ZERO, p.major, p.minor, color)
