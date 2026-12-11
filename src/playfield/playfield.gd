@tool
extends Node2D
class_name PlayField

@export var ball_launch_spot : Vector2 = Vector2(80, 16)
@export var ball_exit_spot : Vector2 = Vector2(250, 60)

@onready var ball_scene : PackedScene = preload("res://src/ball/ball.tscn")

var cannons : Array[Node] = []
func _screen_size() -> Vector2:
	if Engine.is_editor_hint():
		return Vector2(
			ProjectSettings.get_setting("display/window/size/viewport_width"),
			ProjectSettings.get_setting("display/window/size/viewport_height"))
	return get_viewport().get_visible_rect().size
	
func _ready() -> void:
	$PlayGroundBackground.size = _screen_size()
	if Engine.is_editor_hint():
		return
	
	cannons = get_tree().get_nodes_in_group("cannons") as Array[Node]
	launch_ball(0)
	
func launch_ball(index := -1) -> void : 
	if cannons.is_empty() :
		push_error("Manque canons pour lancer une ball")
		return
	var cannon := (cannons.pick_random() if index < 0 else cannons[index]) as Cannon
	var ball := ball_scene.instantiate() as Ball
	add_child(ball)
	ball.scale = Vector2(0.2, 0.2)
	cannon.fire(ball)
