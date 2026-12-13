@tool
extends Area2D

@export var points : int = 50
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
@export var bend_depth : float = 0.0:
	set(value):
		bend_depth = value
		if _sprite == null:
			return
		_sprite.queue_redraw()
@export var max_bend_depth : float = 20.0
@export var bend_x : float = 0.0

@onready var _sprite : Sprite2D = $Sprite
@onready var _collision : CollisionShape2D = $Collision
@onready var _stream : AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	_update_shape()
	body_entered.connect(_bounce_that_ball)
	_stream.bus = "SFX"

func _update_shape() -> void:
	if _sprite != null:
		_sprite.queue_redraw()
	if _collision != null:
		_update_collision()

func _update_collision() -> void:
	var shape = RectangleShape2D.new()
	shape.size = size
	_collision.shape = shape

var _tween : Tween

# copie-colle et modifie du code que dans core_mega_bounce.gd
func _bounce_that_ball(body: Node2D) -> void:
	if not (body is Ball):
		return

	var normal := Vector2.UP.rotated(global_rotation)
	var vel : Vector2 = body.linear_velocity
	if vel.dot(normal) > 0.0:
		return
	
	_stream.play()
	if body is Ball:
		print("HEREe")
		ScoreManager.add_points(body.last_team, points)
		body.score_anim_component.show_score(points, body.last_team == "player")
	vel -= normal * vel.dot(normal)
	body.linear_velocity = vel + normal * force
	if _tween != null:
		_tween.kill()
	_tween = create_tween()
	bend_depth = max_bend_depth
	_tween.tween_property(self, "bend_depth", 0.0, 0.8).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
