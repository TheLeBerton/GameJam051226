@tool
extends Sprite2D


@export var radius := 10.0
@export var color := Color.PALE_VIOLET_RED
var _bounce_tween : Tween
var _base_scale : Vector2

func _ready() -> void:
	_base_scale = scale
	
func _draw() -> void:
	draw_circle(Vector2.ZERO, radius, color)
	queue_redraw()

func bounce()-> void :
	if _bounce_tween and _bounce_tween.is_valid() : 
		_bounce_tween.kill()
	scale = _base_scale
	_bounce_tween = create_tween()
	_bounce_tween.tween_property(self, "scale", Vector2(scale.x + 0.2, scale.y + 0.2), 0.1)
	_bounce_tween.tween_property(self, "scale", scale, 0.1)
