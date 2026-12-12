@tool
extends RigidBody2D
class_name Flipper

var lock : FlipperLock = null


@export_range(0.01, 1.0) var length_ratio := 0.15 :
	set(value) :
		length_ratio = value
		queue_redraw()
@export var max_width := 10.0 : 
	set(v) : 
		max_width = v
		queue_redraw()
@export var min_width := 5.0 : 
	set(v) : 
		min_width = v
		queue_redraw()
@export var color := Color.BLACK
@export var team := "player"

		
func _screen_size() -> Vector2:
	if Engine.is_editor_hint():
		return Vector2(
			ProjectSettings.get_setting("display/window/size/viewport_width"),
			ProjectSettings.get_setting("display/window/size/viewport_height"))
	return get_viewport().get_visible_rect().size
	
func get_point() -> PackedVector2Array :
	var length =  _screen_size().y * length_ratio
	return PackedVector2Array ([
		Vector2(0, -max_width / 2), 
		Vector2(length, -min_width /2),
		Vector2(length, min_width / 2),
		Vector2(0, max_width / 2)
	])
	
func place_on(new_lock : FlipperLock) -> void : 
	if lock and lock != new_lock : 
		lock.flipper = null
	lock = new_lock
	lock.flipper = self
	global_position = lock.global_position
	global_rotation = lock.global_rotation
		
func flip(flipper : RigidBody2D, rest : float, angle : float, current : Tween) -> Tween :
	if current :
		current.kill()
		
	var tween = flipper.create_tween()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(flipper, "rotation", rest + angle, 0.1)
	tween.tween_property(flipper, "rotation", rest, 0.15)
	return tween
