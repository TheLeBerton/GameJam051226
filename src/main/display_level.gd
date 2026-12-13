extends GridContainer

@onready var MainMenu := $"../.."
func _ready() -> void:
	pass # Replace with function body.

func setup(callable : Callable) -> void :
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
		new_button.custom_minimum_size = Vector2(50.0, 50.0)
		if level_unlocked[key][0] == false : 
			new_button.disabled = true
			new_button.modulate = Color(1.0, 0.3, 0.3, 1.0)
		print(new_button.size)
		add_child(new_button)
		
	var back_button := Button.new()
	
	back_button.text = "Back"
	back_button.add_theme_stylebox_override("normal", preload("res://themes/button_style.tres"))
	back_button.add_theme_stylebox_override("pressed", preload("res://themes/button_style.tres"))
	back_button.add_theme_stylebox_override("disabled", preload("res://themes/button_style.tres"))
	back_button.add_theme_stylebox_override("hover", preload("res://themes/button_style_hover.tres"))
	back_button.add_theme_stylebox_override("focus", preload("res://themes/button_style.tres"))
	back_button.connect("pressed", MainMenu.show_core_menu)
	add_child(back_button)
	
func show_up() -> void :
	visible = true
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
