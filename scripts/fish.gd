extends Sprite2D
var t=0.0

func _physics_process(delta):
	var old_x = position.x
	t += delta
	self.position.x=sin(t) * -10
	if position.x>old_x:
		flip_h=false
	else:
		flip_h=true
