extends CollisionShape2D

@onready var sprite := $"../Sprite"

func _ready() -> void:
	var new_shape = CircleShape2D.new()
	new_shape.radius = sprite.radius
	self.shape = new_shape
