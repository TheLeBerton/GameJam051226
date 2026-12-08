@tool
extends StaticBody2D

@export var force := 1500.0
@export var cooldown := 0.5
@export var major := 30:
	set(value):
		major = value
		_update_shape()
@export var minor := 10:
	set(value):
		minor = value
		_update_shape()
@export var amount_point := 30:
		set(value):
			amount_point = value
			_update_shape()

@export var trigger_margin := 5.0: # Marge de la zone de rebond autour de l'ellipse
	set(value):
		trigger_margin = value
		_update_shape()
@export var points := 5

func _update_shape() -> void:
	$Sprite2D.queue_redraw()
	$outer.polygon = _ellipse_points(major, minor)
	$Triga/inner.polygon = _ellipse_points(major + trigger_margin, minor + trigger_margin)
	
var is_bounce_ready := true:
	set(value):
		is_bounce_ready = value
		if is_node_ready():
			$Sprite2D.queue_redraw()

func _ellipse_points(rx: float, ry: float) -> PackedVector2Array:
	var ellipse_points := PackedVector2Array()
	for i in range(amount_point):
		var angle := TAU * i / amount_point
		ellipse_points.append(Vector2(cos(angle) * rx, sin(angle) * ry))
	return ellipse_points

func _ready() -> void:
	_update_shape()
	$Triga.body_entered.connect(_bounce_that_ball)

func _set_is_bounce_ready() -> void:
	is_bounce_ready = true

# Propulse la balle quand elle entre dans `Triga`
# Garde sa vitesse parallele a la plateforme et
# impose la "force" vers le haut du node ( selon sa rotation )
func _bounce_that_ball(body: Node2D) -> void:
	if not is_bounce_ready or not (body is Ball):
		return
	
	var normal := Vector2.UP.rotated(global_rotation)
	var vel : Vector2 = body.linear_velocity
	if vel.dot(normal) > 0.0:
		return
	
	vel -= normal * vel.dot(normal)
	body.linear_velocity = vel + normal * force
	is_bounce_ready = false
	get_tree().create_timer(cooldown).timeout.connect(_set_is_bounce_ready)
