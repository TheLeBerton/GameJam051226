@tool
extends Sprite2D

func _draw() -> void :
	var parent = get_parent()
	draw_colored_polygon(parent.get_point(), parent.color)
