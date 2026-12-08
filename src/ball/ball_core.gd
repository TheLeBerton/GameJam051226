extends RigidBody2D
class_name Ball

@onready var new_position: Vector2 = Vector2.ZERO
@onready var waiting_for_teleport: bool = false
@onready var last_team: String = ""

func _ready() -> void :
	print("yolo")
	body_entered.connect(_bind_last_team)

func _bind_last_team(body: Node2D) -> void:
	if ("team" in body):
		last_team = body.team
	
	if ("points" in body):
		ScoreManager.add_points(last_team, body.points)

func teleport(pos: Vector2) -> void:
	new_position = pos
	waiting_for_teleport = true
	
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if not waiting_for_teleport:
		return
	state.transform.origin = new_position
	state.linear_velocity = Vector2.ZERO
	set_deferred('freeze', true)
	waiting_for_teleport = false
