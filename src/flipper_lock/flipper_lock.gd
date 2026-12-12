extends Node2D
class_name FlipperLock
enum Side {LEFT, RIGHT}
enum Team {PLAYER, AI}
signal clicked(lock : FlipperLock)

var flipper : Flipper = null 
@export var side := Side.LEFT :
	set(value) : 
		side = value 
		_redraw()
@export var team := Team.PLAYER

@onready var _sprite : Sprite2D = $Sprite2D
@onready var _detection : LockDetectionComponent = $DetectionComponent

func _enter_tree() -> void:
	if not Engine.is_editor_hint() : 
		add_to_group("flipper_locks")
		
func _ready() -> void:
	if Engine.is_editor_hint(): 
		return 
	_detection.clicked_on.connect(emit_clicked)

func emit_clicked():
	clicked.emit(self)

func flip_angle() -> float : 
	return deg_to_rad(-90.0 if side == Side.LEFT else 90.0)
	
func _redraw()-> void : 
	if is_node_ready():
		_sprite.queue_redraw()
		
func is_free()-> bool:
	return flipper == null 
