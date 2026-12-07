extends CollisionShape2D

@onready var sprite := $"../Sprite2D"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var new_shape = CircleShape2D.new()
	new_shape.radius = sprite.radius
	self.shape = new_shape
