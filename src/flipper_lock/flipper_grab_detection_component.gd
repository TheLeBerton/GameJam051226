extends Area2D
class_name FlipperGrabDetectionComponent

@onready var flipper_lock : Flipper = get_parent()
signal clicked_on
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	print(viewport)
	print("----")
	print(event)
	
	if event is InputEventMouseButton \
	 	and event.button_index == MOUSE_BUTTON_LEFT \
		and event.pressed :
			clicked_on.emit()
