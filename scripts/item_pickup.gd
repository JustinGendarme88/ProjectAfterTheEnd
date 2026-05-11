extends Area2D

@export var item_data: ItemData

var player_in_range: bool = false

func _ready() -> void:
	if item_data and GameManager.has_item(item_data.id):
		queue_free()
		return

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(_delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		pickup_item()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false

func pickup_item() -> void:
	if item_data == null:
		print("No item data assigned")
		return

	print("Trying to pick up: ", item_data.display_name)
	GameManager.add_item(item_data)
	print("Inventory size after pickup: ", GameManager.inventory.size())

	queue_free()
