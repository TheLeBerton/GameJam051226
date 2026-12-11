extends Control


@onready var _home_button : Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/Button
@onready var _center_container : CenterContainer = $CenterContainer
@onready var _settings_button : Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/Settings

signal home_requested
signal settings_requested

func _ready() -> void:
	_center_container.visible = false
	_home_button.connect("button_down", home_requested.emit)
	_settings_button.connect("button_down", settings_requested.emit)

func _unhandled_input(_event: InputEvent) -> void :
	if Input.is_action_just_pressed("exit_key_pressed"):
		print("EXIT PRESSED")
		if get_tree().paused == true:
			get_tree().paused = false
			_center_container.visible = false
		else:
			get_tree().paused = true
			_center_container.visible = true
