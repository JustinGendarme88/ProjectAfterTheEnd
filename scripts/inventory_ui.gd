extends CanvasLayer

@onready var item_list: ItemList = $Panel/VBoxContainer/ItemList
@onready var description_label: Label = $Panel/VBoxContainer/DescriptionLabel

var is_open: bool = false

func _ready() -> void:
	visible = false
	is_open = false

	item_list.item_selected.connect(_on_item_selected)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("inventory"):
		toggle_inventory()

func toggle_inventory() -> void:
	is_open = !is_open
	visible = is_open

	GameManager.ui_open = is_open

	if is_open:
		refresh_inventory()

func refresh_inventory() -> void:
	item_list.clear()

	description_label.text = "Select an item..."

	if GameManager.inventory.is_empty():
		item_list.add_item("Inventory is empty")
		return

	for item in GameManager.inventory:
		item_list.add_item(item.display_name)

func _on_item_selected(index: int) -> void:
	if index >= GameManager.inventory.size():
		return

	var item = GameManager.inventory[index]

	description_label.text = item.description
