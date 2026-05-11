extends Area2D

@export var spawn_name: String = "SavePointSpawn"

var player_in_range: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	$AnimatedSprite2D.play("idle")

func _process(_delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		GameManager.current_spawn_point = spawn_name
		SaveManager.save_game()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true
		print("Press interact to save.")

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false
