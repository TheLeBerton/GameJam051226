@tool
extends CollisionPolygon2D


func _ready() -> void:
	var screen_size : Vector2 = $"../.."._screen_size()
	var positions = PackedVector2Array([
		Vector2(0, 0),
		Vector2(screen_size.x, 0),	
		Vector2(screen_size.x, screen_size.y),
		Vector2(0, screen_size.y)
	])
	polygon = positions
	build_mode = BuildMode.BUILD_SEGMENTS


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
