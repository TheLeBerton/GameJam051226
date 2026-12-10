extends Control


@onready var _master_slider : HSlider = $VBoxContainer/MasterContainer/HSlider
@onready var _music_slider : HSlider = $VBoxContainer/MusicContainer/HSlider
@onready var _sfx_slider : HSlider = $VBoxContainer/SFXContainer/HSlider

@onready var _home_button : Button = $HomeButton
@onready var main_menu_path : String = "res://src/main/main_menu.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var settings = SettingsManager.load_settings()
	_master_slider.value = SettingsManager.settings["master_volumes"]
	_music_slider.value = SettingsManager.settings["music_volumes"]
	_sfx_slider.value = SettingsManager.settings["sfx_volume"]
	_home_button.connect("button_down", _go_home)

func _go_home() -> void:
	SettingsManager.settings["master_volumes"] = _master_slider.value
	SettingsManager.settings["music_volumes"] = _music_slider.value
	SettingsManager.settings["sfx_volume"] = _sfx_slider.value
	SettingsManager.save_settings()
	get_tree().change_scene_to_file(main_menu_path)
