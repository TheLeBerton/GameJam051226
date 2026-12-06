@tool
extends Sprite2D

@export var size := Vector2(100, 20)
@export var color_ready := Color.GREEN
@export var color_not_ready := Color.RED

func _draw() -> void:
	var color = color_ready if get_parent().is_bounce_ready else color_not_ready
	draw_rect(Rect2(-size / 2.0, size), color)
