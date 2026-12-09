extends Control


@onready var _winner_label: RichTextLabel = $WinnerLabel
@onready var _next_level_button: Button = $NextLevelButton
@onready var _restart_button: Button = $RestartButton
@onready var _home_button: Button = $HomeButton

signal next_level_requested
signal restart_requested
signal home_requested

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	ScoreManager.connect("game_over", _game_finished)
	_winner_label.clear()
	_winner_label.hide()
	_next_level_button.hide()
	_next_level_button.connect("button_down", next_level_requested.emit)
	_restart_button.hide()
	_restart_button.connect("button_down", restart_requested.emit)
	_home_button.hide()
	_home_button.connect("button_down", home_requested.emit)

func _game_finished(winner: String) -> void:
	get_tree().paused = true
	_winner_label.text = "Winner %s" % winner
	_winner_label.show()
	if winner == "player":
		_next_level_button.show()
	else:
		_restart_button.show()
	_home_button.show()
