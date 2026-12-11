extends Control

@onready var button : Button = $Button
@onready var grayscale : ColorRect = $GrayScale
@onready var center : CenterContainer = $CenterContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button.connect("button_down", _on_click)
	grayscale.visible = false
	center.visible = false

func _on_click() -> void:
	if get_tree().paused == true:
		get_tree().paused = false
		grayscale.visible = false
		center.visible = false
	else:
		get_tree().paused = true
		grayscale.visible = true
		center.visible = true
