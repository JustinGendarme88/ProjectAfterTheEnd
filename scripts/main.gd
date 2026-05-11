extends Node2D

@onready var current_world: Node2D = $CurrentWorld

func _ready() -> void:
	GameManager.main = self
	print("Main registered")

func load_world(scene_path: String, spawn_point_name: String = "") -> void:
	print("Main loading world: ", scene_path)

	for child in current_world.get_children():
		child.queue_free()

	var world_scene = load(scene_path)

	if world_scene == null:
		print("Could not load world scene: ", scene_path)
		return

	var world_instance = world_scene.instantiate()
	current_world.add_child(world_instance)

	GameManager.target_spawn = spawn_point_name

	await get_tree().process_frame
	place_player_at_spawn(spawn_point_name)

func place_player_at_spawn(spawn_point_name: String) -> void:
	if GameManager.player == null:
		return

	if spawn_point_name == "":
		return

	var spawn = current_world.find_child(spawn_point_name, true, false)

	if spawn:
		GameManager.player.global_position = spawn.global_position
		print("Player moved to spawn: ", spawn_point_name)
	else:
		print("Spawn not found: ", spawn_point_name)
