extends Control

var main_scene : PackedScene = preload("res://src/main/main_screen.tscn")

@onready var _exit_button : Button = $VBoxContainer/VBoxContainer/ExitButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var start_button : Button = $VBoxContainer/VBoxContainer/StartButton
	start_button.pressed.connect(_on_start_button_pressed)
	_exit_button.connect("button_down", _exit_game)

func _exit_game() -> void:
	get_tree().quit()
	# What to do for web, garder le freeze or close window
	# JavaScriptBridge.eval("window.close()") # Ca marche pas, fin ca close pas la window (web)

func _on_start_button_pressed() -> void : 
	get_tree().change_scene_to_packed(main_scene)
