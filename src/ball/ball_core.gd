extends RigidBody2D
class_name Ball

func _ready() -> void :
	print("yolo")
	pass

func teleport(pos: Vector2) -> void:
	position = pos
