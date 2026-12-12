@tool
extends Flipper
class_name PlayerFlipper

var rest_rotation := 0.0
var anim : Tween
var dragging := false

@onready var _collision : CollisionPolygon2D = $CollisionShape2D


func _enter_tree() -> void:
	if not Engine.is_editor_hint(): 
		add_to_group("player_flippers")

func place_on(new_lock : FlipperLock) -> void :
	if anim : 
		anim.kill()
	super.place_on(new_lock)
	rest_rotation = rotation
	
func do_flip() -> void :
	if lock and not dragging : 
		anim = flip(self, rest_rotation, lock.flip_angle(), anim)
		
func set_dragging(value : bool) -> void : 
	dragging = value
	if anim : 
		anim.kill()
	_collision.set_deferred("disabled", value)
	modulate.a = 0.5 if value else 1.0
