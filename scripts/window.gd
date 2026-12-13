extends ColorRect
var speed = 400

func _process(delta):
	$Light.position.x -= delta*speed
	
	if $Light.position.x < -$Light.size.x:
		$Light.position.x = size.x
		$Light.position.y = randf_range(0, size.y - $Light.position.y)
