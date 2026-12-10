extends Area2D

@export var other_collision: Area2D
@export var force := 2000.0
@export var cooldown := 2.0

@onready var _stream : AudioStreamPlayer2D = $"../AudioStreamPlayer2D"

var incoming := false

func _ready() -> void:
	_stream.bus = "SFX"
	body_entered.connect(_eat_that_ball)
	body_exited.connect(_ball_exited)

func _eat_that_ball(body: Node2D) -> void:
	if not body.is_in_group("ball"):
		return
	if incoming == true:
		return
	ScoreManager.add_points(body.last_team, get_parent().points)
	body.teleport(other_collision.global_position)
	_stream.play()
	other_collision.incoming = true
	get_tree().create_timer(cooldown).timeout.connect(_shoot_the_ball.bind(body))

func _get_direction() -> Vector2:
	if other_collision.name != "A":
		return get_parent().direction_b
	return get_parent().direction_a

func _shoot_the_ball(body: RigidBody2D) -> void:
	_stream.play()
	body.freeze = false
	body.linear_velocity = _get_direction().normalized() * force
	
func _ball_exited(body: Node2D) -> void:
	if not body.is_in_group("ball"):
		return
	incoming = false
