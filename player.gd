extends CharacterBody2D

var speed = 200

func _physics_process(_delta):
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	if direction != 0:
		print(direction)
	var directionUpDown = Input.get_axis("ui_up", "ui_down")
	velocity.y = directionUpDown * speed
	move_and_slide()
