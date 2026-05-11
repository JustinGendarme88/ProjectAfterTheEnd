extends Area2D

var player_in_range: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(_delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		repair_weapon()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false

func repair_weapon() -> void:
	if GameManager.get_flag("sword_repaired"):
		return

	GameManager.set_flag("sword_repaired", true)

	var quest_manager = get_tree().get_first_node_in_group("quest_manager")

	if quest_manager:
		quest_manager.set_current_objective("Find and defeat the creature.")
