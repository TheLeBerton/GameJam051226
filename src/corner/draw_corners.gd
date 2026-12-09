@tool
extends Node

@export var corner_scene: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var size = $".."._screen_size()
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
		corner.add_to_group("corners")
		self.add_child(corner)
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
