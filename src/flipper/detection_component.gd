extends Area2D
class_name DetectionComponent

signal detected_in(entity)
signal detected_out(entity)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("body_entered", entity_detected)
	connect("body_exited", entity_out_detected)

func entity_detected(entity : Node2D) -> void : 
	emit_signal("detected_in", entity)
	
func entity_out_detected(entity : Node2D) -> void : 
	emit_signal("detected_out", entity)
	
