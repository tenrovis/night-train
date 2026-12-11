extends ColorRect
var speed = 400

func _process(delta):
	$Light.position.x -= delta*speed
	
	if $Light.position.x < -5:
		$Light.position.x = 571
