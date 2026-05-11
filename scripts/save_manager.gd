extends Node

const SAVE_PATH := "user://save_game.json"

func save_game() -> void:
	var spawn_to_save := GameManager.current_spawn_point

	if spawn_to_save == "":
		spawn_to_save = GameManager.target_spawn

	var quest_manager = get_tree().get_first_node_in_group("quest_manager")

	var save_data := {
		"current_world": GameManager.current_world_path,
		"target_spawn": spawn_to_save,
		"flags": GameManager.flags,
		"inventory": get_inventory_ids(),
		"active_quest": quest_manager.active_quest if quest_manager else {},
		"player": {
			"health": GameManager.player.health if GameManager.player else 5
		}
	}

	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)

	if file == null:
		print("Could not open save file.")
		return

	file.store_string(JSON.stringify(save_data, "\t"))
	file.close()

	print("Game saved at spawn: ", spawn_to_save)

func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		print("No save file found.")
		return

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	var content := file.get_as_text()
	file.close()

	var json := JSON.new()
	var error := json.parse(content)

	if error != OK:
		print("Could not parse save file.")
		return

	var save_data: Dictionary = json.data

	GameManager.flags = save_data.get("flags", {})
	GameManager.ui_open = false

	GameManager.inventory.clear()

	var saved_inventory: Array = save_data.get("inventory", [])

	for item_id in saved_inventory:
		var item = ItemDatabase.get_item(item_id)

		if item:
			GameManager.inventory.append(item)

	var quest_manager = get_tree().get_first_node_in_group("quest_manager")

	if quest_manager and save_data.has("active_quest"):
		quest_manager.active_quest = save_data["active_quest"]

	var world_path: String = save_data.get("current_world", "res://scenes/world01.tscn")
	var spawn_name: String = save_data.get("target_spawn", "StartSpawn")

	GameManager.current_spawn_point = spawn_name
	GameManager.target_spawn = spawn_name

	GameManager.change_world(world_path, spawn_name)

	await get_tree().process_frame

	if GameManager.player:
		var player_data: Dictionary = save_data.get("player", {})
		GameManager.player.reset_player()
		GameManager.player.health = player_data.get("health", GameManager.player.max_health)

	var quest_ui = get_tree().get_first_node_in_group("quest_ui")

	if quest_ui:
		quest_ui.update_objective()

	print("Game loaded at spawn: ", spawn_name)

func get_inventory_ids() -> Array:
	var item_ids := []

	for item in GameManager.inventory:
		item_ids.append(item.id)

	return item_ids
