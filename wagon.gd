extends Node2D
@export var next_wagon: String

func _on_door_body_entered(body: Node2D) -> void:
	if body.name == "Buck":
		get_tree().change_scene_to_file.call_deferred(next_wagon)
