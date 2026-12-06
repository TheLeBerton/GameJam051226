@tool
extends RigidBody2D

@export var length := 100.0 :
	set(value) :
		length = value
		queue_redraw()
@export var max_width := 24.0 : 
	set(v) : 
		max_width = v
		queue_redraw()
@export var min_width := 24.0 : 
	set(v) : 
		min_width = v
		queue_redraw()
@export var color := Color.BLACK

func get_point() -> PackedVector2Array : 
	return PackedVector2Array ([
		Vector2(0, -max_width / 2), 
		Vector2(length, -min_width /2),
		Vector2(length, min_width / 2),
		Vector2(0, max_width / 2)
	])
