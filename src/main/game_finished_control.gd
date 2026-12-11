extends Control


@onready var _winner_label: Label = $WinnerLabel
@onready var _next_level_button: Button = $NextLevelButton
@onready var _restart_button: Button = $RestartButton
@onready var _home_button: Button = $HomeButton

signal next_level_requested
signal restart_requested
signal home_requested

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	ScoreManager.connect("game_over", _game_finished)
	_next_level_button.connect("button_down", next_level_requested.emit)
	_restart_button.connect("button_down", restart_requested.emit)
	_home_button.connect("button_down", home_requested.emit)


func hide_all() -> void : 
	_winner_label.visible = false
	_next_level_button.visible = false
	_home_button.visible = false
	
func _game_finished(winner: String) -> void:
	get_tree().paused = true
	_winner_label.text = "Winner %s" % winner
	_winner_label.show()
	if winner == "player":
		_next_level_button.show()
	else:
		_restart_button.show()
	_home_button.show()
