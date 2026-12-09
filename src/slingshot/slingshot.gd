@tool
extends Area2D

@export var color : Color = Color.SANDY_BROWN:
	set(value):
		color = value
		_update_shape()

@export var size : Vector2 = Vector2(100, 5):
	set(value):
		size = value
		_update_shape()

@export var force : float = 1500.0
@export var cooldown : float = 0.3

@onready var _sprite : Sprite2D = $Sprite
@onready var _collision : CollisionShape2D = $Collision
var _is_bounce_ready : bool = true

func _ready() -> void:
	_update_shape()
	body_entered.connect(_bounce_that_ball)

func _update_shape() -> void:
	if _sprite != null:
		_sprite.queue_redraw()
	if _collision != null:
		_update_collision()

func _update_collision() -> void:
	var shape = RectangleShape2D.new()
	shape.size = size
	_collision.shape = shape

func _set_is_bounce_ready() -> void:
	_is_bounce_ready = true

# copie-colle du code que dans core_mega_bounce.gd
func _bounce_that_ball(body: Node2D) -> void:
	if not _is_bounce_ready or not (body is Ball):
		return
	
	var normal := Vector2.UP.rotated(global_rotation)
	var vel : Vector2 = body.linear_velocity
	if vel.dot(normal) > 0.0:
		return
	
	vel -= normal * vel.dot(normal)
	body.linear_velocity = vel + normal * force
	_is_bounce_ready = false
	get_tree().create_timer(cooldown).timeout.connect(_set_is_bounce_ready)
