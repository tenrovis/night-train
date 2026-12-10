extends CharacterBody2D

var speed = 200
var gravity = 800

func _physics_process(delta):
	print(velocity)
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	velocity.y += gravity*delta
	move_and_slide()
