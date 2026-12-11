@tool
extends Node2D
class_name Cannon

@export var launch_speed := 250.0
@export var anim_duration := 0.3
@export var barrel_length := 30.0 :
	set(value):
		barrel_length = value
		queue_redraw()
@export var distance_to_exit := 14.0

@export var color := Color.DIM_GRAY

func _enter_tree()-> void : 
	if not Engine.is_editor_hint():
		add_to_group("cannons")

func _draw() -> void : 
	draw_rect(Rect2(Vector2(0, -7), Vector2(barrel_length, 14)), color)
	draw_circle(Vector2.ZERO, 14.0, color.darkened(0.3))

func fire(ball : Ball) -> void : 
	ball.freeze_ball()
	ball.global_position = global_position
	ball.z_index = z_index - 1
	
	var exit_point := to_global(Vector2(barrel_length + distance_to_exit, 0))
	var tween := create_tween()
	tween.tween_property(ball, "global_position", exit_point, anim_duration)
	tween.tween_callback(_release.bind(ball))
	tween.tween_property(self, "scale", Vector2(0.8, 1.15), 0.05)
	
func _release(ball : Ball) -> void :
	ball.z_index += 1
	ball.freeze = false
	ball.freeze_mode = RigidBody2D.FREEZE_MODE_STATIC
	ball.linear_velocity = Vector2.RIGHT.rotated(global_rotation) * launch_speed
