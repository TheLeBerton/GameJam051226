@tool
extends CanvasLayer

@export var corner_scene: PackedScene

func _screen_size() -> Vector2:
	if Engine.is_editor_hint():
		return Vector2(
			ProjectSettings.get_setting("display/window/size/viewport_width"),
			ProjectSettings.get_setting("display/window/size/viewport_height"))
	return get_viewport().get_visible_rect().size

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var size := _screen_size()
	var positions := [
		[Vector2(0, 0), 0.0],
		[Vector2(size.x, 0), PI / 2],
		[Vector2(size.x, size.y), PI],
		[Vector2(0, size.y), -PI / 2]
	]
	for pos in positions:
		var corner := corner_scene.instantiate()
		corner.position = pos[0]
		corner.rotation = pos[1]
		$Corners.add_child(corner)
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
