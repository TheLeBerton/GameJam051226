extends Node
class_name CoreEnemy


@export var detection_component : DetectionComponent 

@onready var flipper_right : RigidBody2D = $Flipper
@onready var flipper_left : RigidBody2D = $Flipper2

var flipper_left_rotation = null
var flipper_right_rotation = null
var flipper_left_global_position = null
var flipper_right_global_position = null

@export var lock_left : FlipperLock
@export var lock_right : FlipperLock

var left_anim : Tween
var right_anim : Tween
var ball_is_in_range := false
var balls_in_range := {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if lock_left and lock_right : 
		flipper_left.place_on(lock_left)
		flipper_right.place_on(lock_right)
		
		flipper_left_rotation = flipper_left.rotation
		flipper_right_rotation = flipper_right.rotation
		flipper_left_global_position = flipper_left.global_position
		flipper_right_global_position = flipper_right.global_position
		
	if detection_component : 
		detection_component.detected_in.connect(ball_in_range)
		detection_component.detected_out.connect(ball_out_range)
		
		
func _process(_delta: float) -> void:
	if ball_is_in_range : 
		var nearest = wich_flipper_is_nearest(balls_in_range.keys()[0])
		flip(nearest)
		


func wich_flipper_is_nearest(ball : Node2D) -> int:
	var ball_pos = ball.global_position
	var distance_to_left = ball_pos.distance_to(flipper_left_global_position)
	var distance_to_right = ball_pos.distance_to(flipper_right_global_position)
	if distance_to_left < distance_to_right :
		return -90
	else : 
		return 90
		
func ball_in_range(entity : Node2D) -> void : 
	if entity is Ball :
		balls_in_range[entity] = true 
		ball_is_in_range = true 

func ball_out_range(entity : Node2D) -> void : 
	if entity is Ball :
		balls_in_range.erase(entity)
		if balls_in_range.is_empty() : 
			ball_is_in_range = false
		
func flip(deg : int) -> void :
	if deg == -90 :	
		left_anim = flipper_left.flip(flipper_left, flipper_left_rotation, deg_to_rad(deg), left_anim)
	else : 
		right_anim = flipper_right.flip(flipper_right, flipper_right_rotation, deg_to_rad(deg), right_anim)
