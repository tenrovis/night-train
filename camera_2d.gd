extends Camera2D
var t = 0.0

func _process(delta):
	t += delta
	offset.y = sin(t * 5) * 2
	
