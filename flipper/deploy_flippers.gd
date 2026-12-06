extends Node


@export var flipper_left : RigidBody2D
@export var flipper_right : RigidBody2D

# Timer rotation left
# timer rotation right

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("bumper_left"):
		var tween = flipper_left.create_tween()
		tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		var rot = flipper_left.rotation
		tween.tween_property(flipper_left, "rotation", rot - deg_to_rad(90), 0.3)
		tween.tween_property(flipper_left, "rotation", rot, 0.3)
		print(flipper_left.rotation)
	elif Input.is_action_just_pressed("bumper_right"):
		var tween = flipper_right.create_tween()
		tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		var rot = flipper_right.rotation
		tween.tween_property(flipper_right, "rotation", rot - deg_to_rad(-90), 0.3)
		tween.tween_property(flipper_right, "rotation", rot, 0.3)
