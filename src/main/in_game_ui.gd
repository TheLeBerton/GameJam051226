extends Control

@onready var player_score := $RichTextLabel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_score.text = "0"
	ScoreManager.score_changed.connect(_update_player_score)


func _update_player_score(who : String, new_points : int) -> void :
	if who == "player" : 
		player_score.text = str(new_points)
