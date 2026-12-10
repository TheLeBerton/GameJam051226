extends Area2D

@export var force := 2000.0
@export var cooldown := 2.0
@export var direction := Vector2.RIGHT
@export var points := 40

@onready var _stream : AudioStreamPlayer2D = $AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_stream.bus = "SFX"
	body_entered.connect(_eat_that_ball)

func _eat_that_ball(body: Node2D) -> void:
	if not body.is_in_group("ball"):
		return
	_stream.play()
	body.set_deferred("freeze", true)
	body.set_deferred("global_position", global_position)
	get_tree().create_timer(cooldown).timeout.connect(_shoot_the_ball.bind(body))
	
func _shoot_the_ball(body: RigidBody2D) -> void:
	body.freeze = false
	body.linear_velocity = direction.normalized() * force
