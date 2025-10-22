extends Area2D
class_name Duck

signal duck_collected

var acceleration: float = 1.0
var velocity: float = 0.0
var rotation_velocity: float = randf_range(1.0, 3.0)

func _ready() -> void:
	monitoring = true
	connect("body_entered", Callable(self, "_on_body_entered"))

func _process(delta: float) -> void:
	velocity += acceleration * delta
	position.y += velocity
	rotation += rotation_velocity * delta

func _on_body_entered(body) -> void:
	if body is player:
		emit_signal("duck_collected")
		queue_free()
