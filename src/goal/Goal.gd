extends Area2D


@onready var playfield := $".."


func _ready() -> void:
	pass # Replace with function body.



func _on_body_entered(body: Node2D) -> void:
	if body is not Ball : 
		return 
	
	body.score_anim_component.show_score(50, body.last_team == "player")
	body.queue_free()
	ScoreManager.add_points(body.last_team, 50)
	await get_tree().process_frame
	
	var balls := get_tree().get_nodes_in_group("ball")
	print(balls)
	if not balls : 
		playfield.launch_ball.call_deferred()
