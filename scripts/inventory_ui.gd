extends CanvasLayer

@onready var panel: Panel = $Panel
@onready var item_list: ItemList = $Panel/VBoxContainer/ItemList
@onready var description_label: Label = $Panel/VBoxContainer/DescriptionLabel

var is_open: bool = false

func _ready() -> void:
	visible = false
	is_open = false

	item_list.select_mode = ItemList.SELECT_SINGLE
	item_list.allow_reselect = true
	
	item_list.item_selected.connect(_on_item_selected)
	item_list.item_activated.connect(_on_item_activated)

func _process(_delta: float) -> void:
	var game_over_ui = get_tree().get_first_node_in_group("game_over_ui")
	var main_menu = get_tree().get_first_node_in_group("main_menu")
	var pause_menu = get_tree().get_first_node_in_group("pause_menu")
	var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")

	if game_over_ui and game_over_ui.visible:
		return

	if main_menu and main_menu.visible:
		return

	if pause_menu and pause_menu.visible:
		return

	if dialogue_ui and dialogue_ui.is_open():
		if is_open:
			close_inventory()
		return

	if Input.is_action_just_pressed("inventory"):
		toggle_inventory()

func toggle_inventory() -> void:
	if is_open:
		close_inventory()
	else:
		open_inventory()

func open_inventory() -> void:
	is_open = true
	visible = true
	GameManager.ui_open = true
	refresh_inventory()

func close_inventory() -> void:
	is_open = false
	visible = false
	GameManager.ui_open = false
	item_list.deselect_all()

func refresh_inventory() -> void:
	item_list.clear()
	description_label.text = "Select an item..."

	if GameManager.inventory.is_empty():
		item_list.add_item("Inventory is empty")
		item_list.set_item_disabled(0, true)
		return
	print("Inventory count: ", GameManager.inventory.size())
	for item in GameManager.inventory:
		item_list.add_item(item.display_name)
	

func _on_item_selected(index: int) -> void:
	show_item_description(index)

func _on_item_activated(index: int) -> void:
	show_item_description(index)

func show_item_description(index: int) -> void:
	if GameManager.inventory.is_empty():
		description_label.text = "Inventory is empty."
		return

	if index < 0 or index >= GameManager.inventory.size():
		return

	var item = GameManager.inventory[index]
	description_label.text = item.description
	
func _input(event):
	if is_open and event is InputEventMouseButton and event.pressed:
		print("Mouse clicked while inventory open")
		print("Selected items: ", item_list.get_selected_items())
