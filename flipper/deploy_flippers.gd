extends Node


@export var flipper_left : RigidBody2D
@export var flipper_right : RigidBody2D
@onready var flipper_left_rotation := flipper_left.rotation
@onready var fliper_right_rotation := flipper_right.rotation
var left_anim : Tween
var rigth_anim : Tween 

func _flip(flipper : RigidBody2D, rest : float, angle : float, current : Tween) -> Tween :
	if current :
		current.kill()
		
	var tween = flipper.create_tween()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(flipper, "rotation", rest + angle, 0.15)
	tween.tween_property(flipper, "rotation", rest, 0.2)
	return tween
	
func _unhandled_input(event: InputEvent) -> void :
	if Input.is_action_just_pressed("bumper_left"):
		left_anim = _flip(flipper_left, flipper_left_rotation, deg_to_rad(-90), left_anim)
	elif Input.is_action_just_pressed("bumper_right"):
		rigth_anim = _flip(flipper_right, fliper_right_rotation, deg_to_rad(90), rigth_anim)
