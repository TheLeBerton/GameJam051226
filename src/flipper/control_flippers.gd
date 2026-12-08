extends Node
class_name CorePlayer

@export var flipper_left : RigidBody2D
@export var flipper_right : RigidBody2D
@onready var flipper_left_rotation := flipper_left.rotation
@onready var fliper_right_rotation := flipper_right.rotation
var left_anim : Tween
var rigth_anim : Tween 

	
func _unhandled_input(event: InputEvent) -> void :
	if Input.is_action_just_pressed("bumper_left"):
		left_anim = flipper_left.flip(flipper_left, flipper_left_rotation, deg_to_rad(-90), left_anim)
	elif Input.is_action_just_pressed("bumper_right"):
		rigth_anim = flipper_right.flip(flipper_right, fliper_right_rotation, deg_to_rad(90), rigth_anim)
