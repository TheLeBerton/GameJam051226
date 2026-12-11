extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SettingsManager.load_settings()
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
