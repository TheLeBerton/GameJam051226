@tool
extends Sprite2D

func _draw() -> void:
	var p := get_parent()
	# offset a position de p.size / 2 pour alligner a la collision
	#draw_rect(Rect2(position - (p.size / 2), p.size), p.color)
	var points := PackedVector2Array()
	points.append(Vector2(-p.size.x / 2, 0))
	points.append(Vector2(p.bend_x, p.bend_depth))
	points.append(Vector2(p.size.x / 2, 0))
	draw_polyline(points, p.color, p.size.y)
