@tool
extends Sprite2D

@export var radius := 14.0:
	set(value):
		radius = value
		queue_redraw()
@export var color := Color.BLACK:
	set(value):
		color = value
		queue_redraw()

func _ready() -> void:
	_update_scale()

func _update_scale() -> void:
	if texture == null:
		return
	scale = Vector2.ONE * (radius * 2.0 / texture.get_width())
