extends Control


@onready var _master_slider : HSlider = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/GridContainer/MasterSlider
@onready var _music_slider : HSlider = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/GridContainer/MusicSlider
@onready var _sfx_slider : HSlider = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/GridContainer/SFXSlider

@onready var _home_button : Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/HomeButton
@onready var main_menu_path : String = "res://src/main/main_menu.tscn"

@onready var _sfx_stream : AudioStreamPlayer2D = $SFXStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_master_slider.value = SettingsManager.get_volume(SettingsManager.Bus.MASTER)
	_music_slider.value = SettingsManager.get_volume(SettingsManager.Bus.MUSIC)

	_sfx_slider.value = SettingsManager.get_volume(SettingsManager.Bus.SFX)
	_sfx_slider.value_changed.connect(_play_sfx_sound)
	_sfx_stream.bus = "SFX"

	_home_button.connect("button_down", _go_home)

func _go_home() -> void:
	SettingsManager.set_volume(SettingsManager.Bus.MASTER, _master_slider.value)
	SettingsManager.set_volume(SettingsManager.Bus.MUSIC, _music_slider.value)
	SettingsManager.set_volume(SettingsManager.Bus.SFX, _sfx_slider.value)
	get_tree().change_scene_to_file(main_menu_path)

func _play_sfx_sound(changed: bool) -> void:
	if not changed:
		return
	SettingsManager.set_volume(SettingsManager.Bus.SFX, _sfx_slider.value)
	_sfx_stream.play()
	
