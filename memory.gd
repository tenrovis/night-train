extends Area2D
var player_near = false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Buck":
				print("Buck is here")


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Buck":
				print("Buck went")
