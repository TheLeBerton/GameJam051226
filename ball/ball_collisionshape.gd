extends CollisionShape2D

@onready var sprite := $"../Sprite2D"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var sprite_size = sprite.radius
	var new_shape = CircleShape2D.new()
	new_shape.radius = sprite_size
	self.shape = new_shape


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
