extends Area2D

@onready var stream := $"../AudioStreamPlayer2D"
@onready var sprite := $"../Sprite2D"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stream.bus = "SFX"
	body_entered.connect(_on_body_enter)
	pass # Replace with function body.


func _on_body_enter(body: Node2D):
	if not body is Ball:
		return
	sprite.bounce()
	stream.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
