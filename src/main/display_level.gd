extends GridContainer


func _ready() -> void:
	pass # Replace with function body.

func show_up(callable : Callable) -> void :
	
	var level_unlocked = SettingsManager.get_level_unlocked()
	
	for key in level_unlocked.keys() : 
		var new_button := Button.new()
		
		new_button.text = str(key)
		new_button.connect("pressed", callable.bind(key))
		new_button.add_theme_stylebox_override("normal", preload("res://themes/button_style.tres"))
		new_button.add_theme_stylebox_override("pressed", preload("res://themes/button_style.tres"))
		new_button.add_theme_stylebox_override("disabled", preload("res://themes/button_style.tres"))
		new_button.add_theme_stylebox_override("hover", preload("res://themes/button_style_hover.tres"))
		new_button.add_theme_stylebox_override("focus", preload("res://themes/button_style.tres"))
		new_button.size = Vector2(150.0, 150.0)
		if level_unlocked[key][0] == false : 
			new_button.disabled = true
			new_button.modulate = Color(1.0, 0.3, 0.3, 1.0)
		print(new_button.size)
		add_child(new_button)
	
	visible = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
