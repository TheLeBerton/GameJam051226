extends Node2D

@onready var detection_component := $Area2D
@export var playfield : PlayField

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(playfield, "Erreur veuillez assignez le playfield dans le MultiplyBallBonus")
	if detection_component :
		detection_component.connect("detected_in", _ask_for_ball)


func _ask_for_ball(entity : Node2D) -> void :
	if entity is Ball :
		var balls := get_tree().get_nodes_in_group("ball")
		if len(balls) > 2 : 
			return
		var nb_of_balls = randi_range(0, 3)
		
		for ball in range(nb_of_balls) :
			playfield.launch_ball(ball)
			
