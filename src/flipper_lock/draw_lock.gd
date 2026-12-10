@tool
extends Sprite2D

const SIZE := 15.0
const HALF := SIZE / 2.0
func _draw() -> void:
	var lock := get_parent() as FlipperLock
	var bg_color := Color.GOLD if lock else Color.GRAY
	
	draw_rect(Rect2(Vector2(-HALF, -HALF), Vector2(SIZE, SIZE)), bg_color)
	draw_circle(Vector2.ZERO, HALF + 1.0, Color.BLACK)
	# to debug 
	draw_line(Vector2.ZERO, Vector2(25, 0), Color.WHITE, 2.0)
