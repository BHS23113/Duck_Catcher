extends Node2D

@onready var duck_prefab = preload("res://duck.tscn")
var score := 0

func _ready() -> void:
	_update_ui()  # show initial score

func _update_ui():
	$game_ui/score_label.text = "Score: " + str(score)

func duck_caught():
	score += 1
	_update_ui()

func _process(delta: float) -> void:
	pass

func _on_duck_spawn_timer_timeout() -> void:
	# Spawn a duck
	randomize()
	var duck = duck_prefab.instantiate()
	duck.position = Vector2(randi_range(10,1024), -50)
	duck.rotation = randf_range(0, 2 * PI)
	add_child(duck)

	# Connect the duck's signal to this scene's function (Godot 4 needs a Callable)
	duck.connect("duck_collected", Callable(self, "_on_duck_caught"))

# This is the actual function that will be called when the signal is emitted
func _on_duck_caught():
	duck_caught()
