extends Control

@export var offset := Vector2(8, -16)
@onready var text_label := $RichTextLabel
@onready var ball := get_parent() as Node2D
var _tween : Tween = null

func _ready() -> void:
	top_level = true
	text_label.visible = false


func show_score(amount : int, team : bool = true) -> void :
	
	var color := "green" if team else "red"
	text_label.text = "[color=%s]+%d[/color]" % [color, amount]
	global_position = ball.global_position + offset
	modulate.a = 1.0
	text_label.visible = true
	await get_tree().create_timer(1.0).timeout
	$RichTextLabel.visible = false
	
	if _tween : 
		_tween.kill()
		_tween.create_tween()
		_tween.tween_property(self, "global_position:y", global_position.y - 20, 1.0)
		_tween.parallel().tween_property(self, "modulate:a", 0.0, 1.0)
		_tween.tween_callback(func() : text_label.visible = false)
