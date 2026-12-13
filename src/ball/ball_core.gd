extends RigidBody2D
class_name Ball

@export var max_speed := 1100.0
@onready var new_position: Vector2 = Vector2.ZERO
@onready var waiting_for_teleport: bool = false
@onready var last_team: String = ""
@onready var score_anim_component := $ScoreAnimComponent

func _ready() -> void :
	print("yolo")
	add_to_group("ball")
	body_entered.connect(_bind_last_team)

func _bind_last_team(body: Node2D) -> void:
	if ("team" in body):
		last_team = body.team
	
	elif ("points" in body):
		ScoreManager.add_points(last_team, body.points)
		score_anim_component.show_score(body.points, last_team == "player")

func teleport(pos: Vector2) -> void:
	new_position = pos
	waiting_for_teleport = true
	
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if waiting_for_teleport:
		state.transform.origin = new_position
		state.linear_velocity = Vector2.ZERO
		set_deferred('freeze', true)
		waiting_for_teleport = false
	#print(linear_velocity.length())
	state.linear_velocity = state.linear_velocity.limit_length(max_speed)

func freeze_ball()-> void : 
	freeze_mode = RigidBody2D.FREEZE_MODE_KINEMATIC
	freeze = true
