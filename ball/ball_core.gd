extends RigidBody2D


func _ready() -> void:
	pass

func teleport(pos: Vector2) -> void:
	position = pos
