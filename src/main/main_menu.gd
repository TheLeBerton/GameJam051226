extends Control

var main_scene : PackedScene = preload("res://src/main/main_screen.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var start_button : Button = $VBoxContainer/VBoxContainer/StartButton
	start_button.pressed.connect(_on_start_button_pressed)
	

func _on_start_button_pressed() -> void : 
	get_tree().change_scene_to_packed(main_scene)
