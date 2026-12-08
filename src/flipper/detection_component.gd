extends Area2D
class_name DetectionComponent

signal detected_in(entity)
signal detected_out(entity)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("body_entered", entity_detected)
	connect("body_exited", entity_out_detected)

func entity_detected(entity : Node2D) -> void : 
	print("trigger3")
	emit_signal("detected_in", entity)
	
func entity_out_detected(entity : Node2D) -> void : 
	print("trigger2")
	emit_signal("detected_out", entity)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
