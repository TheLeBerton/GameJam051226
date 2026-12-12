extends Node2D
class_name LockManager


@export var snap_distance := 40.0
@export var enable_placement := true

var _locks : Array[FlipperLock] = []
var _dragged : PlayerFlipper = null
var _origin_lock : FlipperLock = null
var _target_lock : FlipperLock = null


func _ready() -> void:
	for node in get_tree().get_nodes_in_group("flipper_locks") as Array[FlipperLock]:
		_locks.append(node)
		node.clicked.connect(_on_lock_clicked)
		
	await get_tree().process_frame
	_setup_flippers("player_flippers")
	#_setup_flippers("EnemyFlippers")
	#or create flippers here maybe


func _setup_flippers(group_to_setup : String = "player_flippers") :
	var flippers = get_tree().get_nodes_in_group(group_to_setup)
	var left_lock : FlipperLock
	var right_lock : FlipperLock
	if group_to_setup == "player_flippers" :
		left_lock = _locks[0]
		right_lock = _locks[1]
	assert(flippers.size() >= 2 and _locks.size() >= 2, "il doit y avoir au moins 2 flipper sur le terrain") 
	flippers[0].place_on(left_lock)
	flippers[1].place_on(right_lock)
	
func is_dragging()-> bool : 
	return _dragged != null 

func _on_lock_clicked(lock : FlipperLock) -> void : 
	if not enable_placement or not lock.flipper is PlayerFlipper or is_dragging() or lock.is_free():
		return 
	_dragged = lock.flipper
	_origin_lock = lock
	_dragged.set_dragging(true)

func _is_clicked_event(event : InputEvent) -> bool : 
	return event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed 
		
func _input(event : InputEvent) -> void :
	if not is_dragging() : 
		return 
	
	if event is InputEventMouseMotion :
		var mouse_pos = get_global_mouse_position()
		_target_lock = _nearest_free_lock(mouse_pos, snap_distance)
		_dragged.global_position = mouse_pos
		_dragged.global_rotation = _origin_lock.global_rotation
		
	elif _is_clicked_event(event) : 
		_drop()

func _drop() -> void : 
	var dest = _target_lock if _target_lock else _origin_lock
	_target_lock = null
	_dragged.set_dragging(false)
	_dragged.place_on(dest)
	_dragged = null
	_origin_lock = null
	
func _nearest_free_lock(pos : Vector2, max_dist : float) -> FlipperLock :
	var best : FlipperLock = null
	var best_dist := max_dist
	
	for lock in _locks : 
		if not lock.is_free():
			continue
		var tmp := pos.distance_to(lock.global_position)
		if tmp < best_dist : 
			best = lock
			best_dist = tmp
	return best
		
	
