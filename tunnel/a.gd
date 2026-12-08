extends Area2D

@export var other_collision: Area2D
@export var force := 2000.0
@export var cooldown := 2.0

@onready var direction := Vector2(randf_range(-1, 1), randf_range(-1, 1))

var incoming := false

func _ready() -> void:
	body_entered.connect(_eat_that_ball)

func _eat_that_ball(body: Node2D) -> void:
	print(other_collision.position)
	if not body.is_in_group("ball"):
		return
	if incoming == true:
		return
	body.set_deferred("freeze", true)
	body.teleport(other_collision.position)
	#body.set_deferred("global_position", other_collision.position)
	other_collision.incoming = true
	print(body.global_position)
	print(PhysicsServer2D.body_get_state(body.get_rid(), PhysicsServer2D.BODY_STATE_TRANSFORM).origin)
	get_tree().create_timer(cooldown).timeout.connect(_shoot_the_ball.bind(body))
	
func _shoot_the_ball(body: RigidBody2D) -> void:
	body.freeze = false
	body.linear_velocity = direction.normalized() * force
	other_collision.incoming = false
