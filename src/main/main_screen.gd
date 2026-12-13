extends Node2D

@onready var game_finished_control : Control = $CanvasLayer/GameFinishedControl
@onready var main_menu_path : String = "res://src/main/main_menu.tscn"
@onready var pause_control : Control = $CanvasLayer/Pause
@onready var camera : Camera2D = $Camera2D
var camera_animation : Tween = null
var actual_level : int = -1
var actual_level_node : Node2D = null
var _settings_scene_path : String = "res://src/settings/settings.tscn"
var nb_of_level : int = -1

func _ready() -> void:
	await get_tree().process_frame
	#print(DisplayServer.window_get_size())
	actual_level_node = SettingsManager.selected_level.instantiate()
	nb_of_level = len(SettingsManager.level_unlocked)
	actual_level = SettingsManager.selected_level_int
	add_child(actual_level_node)
	game_finished_control.connect("next_level_requested", _next_level)
	game_finished_control.connect("restart_requested", _restart_level)
	game_finished_control.connect("home_requested", _go_home)
	pause_control.connect("home_requested", _go_home)
	pause_control.connect("settings_requested", _open_settings)

func _next_level() -> void:
	actual_level += 1
	if actual_level > nb_of_level : 
		_go_home()
		return 
		
	SettingsManager.selected_level_int = actual_level
	remove_child(actual_level_node)
	actual_level_node.queue_free()
	
	SettingsManager.level_unlocked[str(actual_level)][0] = true
	SettingsManager.selected_level = SettingsManager.level_unlocked[str(actual_level)][1]
	SettingsManager.save_settings()
	print("Next level here")
	game_finished_control.hide_all()
	_restart_level()
	
func _restart_level() -> void:
	ScoreManager.reset()
	get_tree().paused = false
	game_finished_control.visible = false
	get_tree().reload_current_scene()

func _go_home() -> void:
	ScoreManager.reset()
	get_tree().paused = false
	get_tree().change_scene_to_file(main_menu_path)


func _open_settings() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(_settings_scene_path)
	
func operate_camera_rotation() -> void :
	if camera_animation and camera_animation.is_running() :
		return
	camera_animation = create_tween()

	camera_animation.tween_property(camera, "rotation", camera.rotation + PI, 1.0)


func _on_button_pressed() -> void:
	operate_camera_rotation()
