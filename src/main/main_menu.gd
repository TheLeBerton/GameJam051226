extends Control

var main_scene : PackedScene = preload("res://src/main/main_screen.tscn")
var _settings_scene : PackedScene = preload("res://src/settings/settings.tscn")
@onready var _choose_level_menu : Control = $ChooseLevelMenu/GridContainer
@onready var _core_menu : Control = $VBoxContainer/VBoxContainer
@onready var _settings_button : Button = $VBoxContainer/VBoxContainer/SettingsButton
@onready var _exit_button : Button = $VBoxContainer/VBoxContainer/ExitButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SettingsManager.load_settings()
	var start_button : Button = $VBoxContainer/VBoxContainer/StartButton
	_choose_level_menu.setup(_on_level_selected)
	_choose_level_menu.visible = false
	start_button.pressed.connect(_on_start_button_pressed)
	_settings_button.connect("button_down", _settings_button_pressed)
	_exit_button.connect("button_down", _exit_game)

func show_core_menu()-> void : 
	_choose_level_menu.visible = false
	_core_menu.visible = true
	
func _exit_game() -> void:
	get_tree().quit()
	# What to do for web, garder le freeze or close window
	# JavaScriptBridge.eval("window.close()") # Ca marche pas, fin ca close pas la window (web)

func _on_start_button_pressed() -> void :
	_core_menu.visible = false
	_choose_level_menu.show_up()

func _on_level_selected(_level : String)-> void :
	print(SettingsManager.level_unlocked[_level]) 
	var level_selected = SettingsManager.level_unlocked[_level][1]
	SettingsManager.selected_level = level_selected
	SettingsManager.selected_level_int = int(_level)
	get_tree().change_scene_to_packed(main_scene)
	
func _settings_button_pressed() -> void :
	get_tree().change_scene_to_packed(_settings_scene)
