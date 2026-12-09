extends Node


@onready var _winner_label: RichTextLabel = $Control/WinnerLabel
@onready var _next_level_button: Button = $Control/NextLevelButton
@onready var _restart_button: Button = $Control/RestartButton
@onready var _home_button: Button = $Control/HomeButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	ScoreManager.connect("game_over", _game_finished)
	_winner_label.clear()
	_winner_label.hide()
	_next_level_button.hide()
	_next_level_button.connect("button_down", _next_level)
	_restart_button.hide()
	_restart_button.connect("button_down", _restart_level)
	_home_button.hide()
	_home_button.connect("button_down", _go_home)
	#print(DisplayServer.window_get_size())
	pass # Replace with function body.

func _next_level() -> void:
	print("Next level here")

func _restart_level() -> void:
	print("Restarting level")

func _go_home() -> void:
	print("Going home")

func _game_finished(winner: String) -> void:
	get_tree().paused = true
	_winner_label.text = "Winner %s" % winner
	_winner_label.show()
	if winner == "player":
		_next_level_button.show()
	else:
		_restart_button.show()
	_home_button.show()
