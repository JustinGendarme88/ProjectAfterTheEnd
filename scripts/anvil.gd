extends Area2D

var player_in_range: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	print("Anvil ready")

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		print("Interact pressed. Player in range: ", player_in_range)

	if player_in_range and Input.is_action_just_pressed("interact"):
		repair_weapon()

func _on_body_entered(body: Node2D) -> void:
	print("Entered anvil area: ", body.name)

	if body.name == "Player":
		player_in_range = true

func _on_body_exited(body: Node2D) -> void:
	print("Exited anvil area: ", body.name)

	if body.name == "Player":
		player_in_range = false

func repair_weapon() -> void:
	if GameManager.get_flag("sword_repaired"):
		print("Sword already repaired")
		return

	GameManager.set_flag("sword_repaired", true)
	print("Sword repaired")
