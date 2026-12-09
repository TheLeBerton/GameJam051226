extends Node
class_name CorePlayer

@export var flipper_left : RigidBody2D
@export var flipper_right : RigidBody2D
@export var move_speed := 100.0
@onready var flipper_left_rotation := flipper_left.rotation
@onready var fliper_right_rotation := flipper_right.rotation
var left_anim : Tween
var rigth_anim : Tween 

@onready var start_position_left := flipper_left.global_position
@onready var start_position_right := flipper_right.global_position
var end_position_left : Vector2
var end_position_right : Vector2
func _ready() -> void:
	# Premier coin créé = coin haut-gauche (position (0,0), rotation 0)
	var corner = get_tree().get_first_node_in_group("corners")
	if corner == null:
		push_warning("Aucun coin trouvé : le flipper gauche ne bougera pas")
		end_position_left = start_position_left
		return
	var m : float = corner.get_leg_length()

	var hyp_end : Vector2 = corner.to_global(Vector2(m, 0))  # bout haut de l'hypoténuse
	var dir := Vector2(1, -1).normalized()                    # direction de l'hypoténuse (45°)

	# Distance à parcourir le long de la diagonale pour arriver au bout du triangle
	var distance := (hyp_end - start_position_left).dot(dir)
	end_position_left = start_position_left + dir * distance

func _move_flipper(flipper : RigidBody2D, target : Vector2, delta : float) -> void :
	var to_target : Vector2 = (target - flipper.global_position)
	var step := move_speed * delta
	if to_target.length() <= step : 
		flipper.move_and_collide(to_target)
	else : 
		flipper.move_and_collide(to_target.normalized() * step)

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("move_flipper") :
		_move_flipper(flipper_left, end_position_left, delta)
		
func _unhandled_input(_event: InputEvent) -> void :
	if Input.is_action_just_pressed("bumper_left"):
		left_anim = flipper_left.flip(flipper_left, flipper_left_rotation, deg_to_rad(-90), left_anim)
	elif Input.is_action_just_pressed("bumper_right"):
		rigth_anim = flipper_right.flip(flipper_right, fliper_right_rotation, deg_to_rad(90), rigth_anim)
