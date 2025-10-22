extends CharacterBody2D

class_name player

func _process(delta):
	if Input.is_action_pressed("player_up") and position.y > -450:
		position.y += -10
	if Input.is_action_pressed("player_down") and position.y < 80:
		position.y += 10
	if Input.is_action_pressed("player_right") and position.x < 450:
		position.x += 10
	if Input.is_action_pressed("player_left") and position.x > -470:
		position.x += -10
