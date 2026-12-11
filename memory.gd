extends Area2D
var player_near = false
@export var memoryLabel: Label
@export var LabelText: String

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Buck":
				print("Buck is here")
				player_near = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Buck":
				print("Buck went")
				player_near = false
				memoryLabel.visible=false

func _process(_delta):
	memoryLabel.text=LabelText
	if player_near and Input.is_action_just_pressed("interact"):
		memoryLabel.visible=true
	
