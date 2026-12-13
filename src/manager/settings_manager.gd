extends Node

const SETTINGS_PATH := "user://settings.cfg"

#other setts later
var settings := {
	"master_volume" : 1.0,
	"music_volume" : 0.4,
	"sfx_volume" : 1.0,
}

var level_unlocked := {
	"1" : [true, preload("res://src/levels/level_one/level_one.tscn")],
	"2" : [false, preload("res://src/levels/level_two/level_two.tscn")],
	"3" : [false, preload("res://src/levels/level_three/level_three.tscn")]
}
var selected_level : PackedScene  = null
var selected_level_int : int = -1
enum Bus { MASTER, MUSIC, SFX }

class BusInfo:
	var bus: String
	var key: String
	func _init(b: String, k: String) -> void:
		bus = b
		key = k

var buses := {
	Bus.MASTER: BusInfo.new("Master", "master_volume"),
	Bus.MUSIC: BusInfo.new("Music", "music_volume"),
	Bus.SFX: BusInfo.new("SFX", "sfx_volume"),
}

func _ready() -> void:
	load_settings()

func save_settings():
	var config_file = ConfigFile.new()
	
	for key in settings : 
		config_file.set_value("settings", key, settings[key])
	
	for key in level_unlocked : 
		config_file.set_value("level_unlocked", key, level_unlocked[key]) 
		
	config_file.save(SETTINGS_PATH)
	
func load_settings() : 
	var config_file = ConfigFile.new()
	
	var error = config_file.load(SETTINGS_PATH)
	if error != OK : 
		save_settings()
		return
	
	for key in settings : 
		settings[key] = config_file.get_value("settings", key, settings[key])
	
	for key in level_unlocked : 
		level_unlocked[key] = config_file.get_value("level_unlocked", key, level_unlocked[key])

	for bus in buses.keys():
		_update_audio_server(bus)

func _bus_bus(bus: Bus) -> String:
	return buses[bus].bus

func _bus_key(bus: Bus) -> String:
	return buses[bus].key

func _update_audio_server(bus: Bus) -> void:
	var idx := AudioServer.get_bus_index(_bus_bus(bus))
	AudioServer.set_bus_volume_db(idx, linear_to_db(settings[_bus_key(bus)]))

func get_volume(bus: Bus) -> float:
	return settings[_bus_key(bus)]

func get_level_unlocked() -> Dictionary : 
	return level_unlocked
	
func set_volume(bus: Bus, value: float) -> void:
	if value < 0.0 or value > 1.0:
		return
	settings[_bus_key(bus)] = value
	_update_audio_server(bus)
	save_settings()
