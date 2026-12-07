extends Area2D

@export var force := 2000.0
@export var cooldown := 2.0
@export var direction := Vector2.RIGHT

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_eat_that_ball)

func _eat_that_ball(body: Node2D) -> void:
	if not (body is RigidBody2D):
		return
	body.set_deferred("freeze", true)
	body.set_deferred("global_position", global_position)
	print("EATEN")
	get_tree().create_timer(cooldown).timeout.connect(_shoot_the_ball.bind(body))
	
func _shoot_the_ball(body: RigidBody2D) -> void:
	body.set_deferred("freeze", false)
	var vel : Vector2 = body.linear_velocity
	var vel_dot := vel.dot(direction)
	if vel_dot > 0.0:
		return
	
	vel -= direction * vel_dot
	body.linear_velocity = vel + direction * force
