extends Area2D


@onready var playfield := $".."


func _ready() -> void:
	pass # Replace with function body.



func _on_body_entered(body: Node2D) -> void:
	if body is not Ball : 
		return 
	
	body.queue_free()
	ScoreManager.add_points(body.last_team, 50) 
	playfield.launch_ball.call_deferred()
