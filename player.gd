extends CharacterBody2D

var speed = 200 #test... orig 200
var gravity = 800
var t = 0.0

func _physics_process(delta):
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	velocity.y += gravity*delta
	t += delta
	if direction != 0:
		$Sprite2D.position.y = abs(sin(t * 10)) * -2.5
	else:
		$Sprite2D.position.y = 0
	move_and_slide()
