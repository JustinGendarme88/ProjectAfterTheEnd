extends Node

var player: Node2D = null

var target_spawn: String = ""
var current_spawn_point: String = ""

var flags := {
	"sword_repaired": false
}

var inventory: Array[ItemData] = []
var ui_open: bool = false

func register_player(new_player: Node2D) -> void:
	player = new_player

func unregister_player(old_player: Node2D) -> void:
	if player == old_player:
		player = null

func set_spawn_point(spawn_point_name: String) -> void:
	current_spawn_point = spawn_point_name
	target_spawn = spawn_point_name

func add_item(item: ItemData) -> void:
	if item == null:
		return

	if has_item(item.id):
		print("Item already in inventory: ", item.display_name)
		return

	inventory.append(item)
	print("Item added: ", item.display_name)

func has_item(item_id: String) -> bool:
	for item in inventory:
		if item.id == item_id:
			return true

	return false

func remove_item(item_id: String) -> void:
	for i in range(inventory.size()):
		if inventory[i].id == item_id:
			print("Item removed: ", inventory[i].display_name)
			inventory.remove_at(i)
			return

func set_flag(flag_name: String, value: bool) -> void:
	flags[flag_name] = value

func get_flag(flag_name: String) -> bool:
	return flags.get(flag_name, false)

func change_world(scene_path: String, spawn_point_name: String) -> void:
	target_spawn = spawn_point_name
	get_tree().change_scene_to_file(scene_path)
