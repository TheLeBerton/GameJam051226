extends Node

const SETTINGS_PATH := "user://settings.cfg"

#other setts later
var settings := {
	"master_volumes" : 1.0,
	"music_volumes" : 0.8,	
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_settings()
	pass # Replace with function body.

func save_settings():
	var config_file = ConfigFile.new()
	
	for key in settings : 
		config_file.set_value("settings", key, settings[key])
		
	config_file.save(SETTINGS_PATH)
	
func load_settings() : 
	var config_file = ConfigFile.new()
	
	var error = config_file.load(SETTINGS_PATH)
	if error != OK : 
		save_settings()
		return
	
	for key in settings : 
		settings[key] = config_file.get_value("settings", key, settings[key])
		
	#apply settings 
