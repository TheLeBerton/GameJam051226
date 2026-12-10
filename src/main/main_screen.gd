extends Node

@onready var game_finished_control : Control = $GameFinishedControl
@onready var main_menu_path : String = "res://src/main/main_menu.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	#print(DisplayServer.window_get_size())
	game_finished_control.connect("next_level_requested", _next_level)
	game_finished_control.connect("restart_requested", _restart_level)
	game_finished_control.connect("home_requested", _go_home)

func _next_level() -> void:
	print("Next level here")

func _restart_level() -> void:
	ScoreManager.reset()
	get_tree().paused = false
	get_tree().reload_current_scene()

func _go_home() -> void:
	ScoreManager.reset()
	get_tree().paused = false
	get_tree().change_scene_to_file(main_menu_path)
	
