extends Node2D

@onready var detection_component := $Area2D
@export var playfield : PlayField
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(playfield, "Erreur veuillez assignez le playfield dans le MultiplyBallBonus")
	if detection_component :
		detection_component.connect("detected_in", _camera_rotation)


func _camera_rotation(entity : Node2D) -> void :
	if not entity is Ball : 
		return  
	var main_screen = get_tree().get_root().get_node("MainScreen")
	
	main_screen.operate_camera_rotation()
