@tool
extends Node

@export var points := 30

@export var position_a: Vector2:
	set(value):
		position_a = value
		$A.position = value
		
@export var position_b: Vector2:
	set(value):
		position_b = value
		$B.position = value
		
@export var direction_a := Vector2.LEFT
@export var direction_b := Vector2.RIGHT
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
