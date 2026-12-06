@tool
extends StaticBody2D

@export var force := 1500.0
@export var cooldown := 0.5

var is_bounce_ready := true:
	set(value) :
		is_bounce_ready = value
		$Sprite2D.queue_redraw()

func _ready() -> void:
	$Triga.body_entered.connect(_bounce_that_ball)

func _set_is_bounce_ready() -> void:
	is_bounce_ready = true

# Propulse la balle quand elle entre dans `Triga`
# Garde sa vitesse parallele a la plateforme et
# impose la "force" vers le haut du node ( selon sa rotation )
func _bounce_that_ball(body: Node2D) -> void:
	if not is_bounce_ready or not (body is RigidBody2D):
		return
	
	var normal := Vector2.UP.rotated(global_rotation)
	var vel : Vector2 = body.linear_velocity
	if vel.dot(normal) > 0.0:
		return
	
	vel -= normal * vel.dot(normal)
	body.linear_velocity = vel + normal * force
	is_bounce_ready = false
	get_tree().create_timer(cooldown).timeout.connect(_set_is_bounce_ready)
