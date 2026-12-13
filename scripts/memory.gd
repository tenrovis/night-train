extends Area2D
var player_near = false
@export var memoryLabel: Label
@export var LabelText: String
@export var stage: int = 1
@export var fish: Sprite2D
@export var aquarium: Sprite2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Buck":
				player_near = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Buck":
				player_near = false
				memoryLabel.visible=false

func _process(_delta):
	if player_near and Input.is_action_just_pressed("interact"):
		memoryLabel.visible=true
	
	
func _ready():
	memoryLabel.text=LabelText
	if stage==4:
		fish.visible=false
		aquarium.modulate=Color("#555555")
	elif stage == 3:
		aquarium.modulate=Color(0.257, 0.303, 0.4, 1.0)
		fish.modulate = Color(0.517, 0.317, 0.12, 1.0)
	elif stage == 0:
		fish.visible = false
		$ColorRect2.visible = false
		aquarium.visible = false
		
