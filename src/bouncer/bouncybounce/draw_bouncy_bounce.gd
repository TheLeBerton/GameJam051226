@tool
extends Sprite2D


@export var radius := 10.0
@export var color := Color.PALE_VIOLET_RED

# Called when the node enters the scene tree for the first time.

func _draw() -> void:
	#draw_circle(Vector2.ZERO, radius, color)
	#queue_redraw()
	pass

func bounce()-> void :
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2(scale.x + 0.1, scale.y + 0.1), 0.1)
	tween.tween_property(self, "scale", scale, 0.1)
