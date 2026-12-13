extends Node
class_name CoreEnemy

enum difficulty {SIMPLE, AVERAGE, HARD}

@export var detection_component : DetectionComponent 
@export var AI_difficulty : difficulty = difficulty.SIMPLE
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
var left_cooldown : float
var right_cooldown : float
var ball_is_in_range := false
var balls_in_range := {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(lock_left and lock_right, "CoreEnemy : assigne lock_left et lock_right dans l'inspecteur")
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
		
		
func _physics_process(delta: float) -> void:
	left_cooldown = maxf(left_cooldown - delta, 0.0)
	right_cooldown = maxf(right_cooldown - delta, 0.0)
	var nearest = _most_dangerous_ball()
	if not nearest : 
		return
	
	var t_left := _time_to_reach(nearest, flipper_left)
	var t_right := _time_to_reach(nearest, flipper_right)
	var cd := left_cooldown if t_left > t_right else right_cooldown
	
	if cd == 0.0 : 
		var to_flip := flipper_left if t_left > t_right else flipper_right
		flip(rad_to_deg(to_flip.lock.flip_angle()))
		
func _most_dangerous_ball():
	var best : Ball = null
	var best_time := INF
	
	for ball in balls_in_range.keys() : 
		if not is_instance_valid(ball) : 
			balls_in_range.erase(ball)
			continue
		var time_to_reach := minf(_time_to_reach(ball, flipper_left), _time_to_reach(ball, flipper_right))
		if time_to_reach < best_time : 
			best_time = time_to_reach
			best = ball
	return best

func _time_to_reach(ball : Ball, flipper : Flipper) -> float : 
	if ball.linear_velocity.x < 0.0 : 
		return INF
	
	var reach := flipper.get_point()[1].x
	var dist := ball.global_position.distance_to(flipper.global_position) - reach
	if dist <= 0.0 : 
		return 0.0
	return dist / maxf(ball.linear_velocity.length(), 1.0)
	
func ball_in_range(entity : Node2D) -> void : 
	if entity is Ball :
		balls_in_range[entity] = true 

func ball_out_range(entity : Node2D) -> void : 
	balls_in_range.erase(entity)

		
func flip(deg : int) -> void :
	if deg == -90 :	
		left_anim = flipper_left.flip(flipper_left, flipper_left_rotation, deg_to_rad(deg), left_anim)
	else : 
		right_anim = flipper_right.flip(flipper_right, flipper_right_rotation, deg_to_rad(deg), right_anim)
