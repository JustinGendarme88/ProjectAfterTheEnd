extends Node

var current_world_path: String = "res://scenes/world01.tscn"

var player: Node2D = null
var main: Node = null
var target_spawn: String = ""
var current_spawn_point: String = ""

var flags := {
	"sword_repaired": false,
	"boss_defeated": false,
	"final_dialogue_done": false,
	"karlach_intro_done": false
}

var boss_music_active: bool = false
	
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
		return

	inventory.append(item)

func has_item(item_id: String) -> bool:
	for item in inventory:
		if item.id == item_id:
			return true

	return false

func remove_item(item_id: String) -> void:
	for i in range(inventory.size()):
		if inventory[i].id == item_id:
			inventory.remove_at(i)
			return

func set_flag(flag_name: String, value: bool) -> void:
	flags[flag_name] = value

func get_flag(flag_name: String) -> bool:
	return flags.get(flag_name, false)

func change_world(scene_path: String, spawn_point_name: String = "") -> void:
	current_world_path = scene_path
	target_spawn = spawn_point_name

	if main and main.has_method("load_world"):
		main.load_world(scene_path, spawn_point_name)

func reset_demo() -> void:
	current_world_path = "res://scenes/world01.tscn"

	flags["sword_repaired"] = false
	flags["boss_defeated"] = false
	flags["final_dialogue_done"] = false
	flags["karlach_intro_done"] = false

	boss_music_active = false
	inventory.clear()
	ui_open = false
	target_spawn = ""
	current_spawn_point = ""

	var quest_manager = get_tree().get_first_node_in_group("quest_manager")

	if quest_manager and quest_manager.has_method("reset_quest"):
		quest_manager.reset_quest()

	var quest_ui = get_tree().get_first_node_in_group("quest_ui")

	if quest_ui and quest_ui.has_method("update_objective"):
		quest_ui.update_objective()

	if player and player.has_method("reset_player"):
		player.reset_player()
