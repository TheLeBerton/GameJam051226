extends Node
class_name CorePlayer

@export var flipper_left : PlayerFlipper
@export var flipper_right : PlayerFlipper

		
func _unhandled_input(_event: InputEvent) -> void :
	if Input.is_action_just_pressed("bumper_left") and flipper_left.lock:
		print("yolooo")
		flipper_left.do_flip()
	elif Input.is_action_just_pressed("bumper_right") and flipper_right.lock:
		flipper_right.do_flip() 
