extends Node2D

@export var camera_limit_left: int = 0
@export var camera_limit_top: int = 0
@export var camera_limit_right: int = 2000
@export var camera_limit_bottom: int = 1200

func _ready():
	if not GameManager.get_flag("boss_defeated"):
		if not GameManager.boss_music_active:
			MusicManager.play_exploration_music()
	
	if GameManager.target_spawn != "":
		var spawn = get_node_or_null(GameManager.target_spawn)
		
		if spawn:
			GameManager.player.global_position = spawn.global_position
			print("Player moved to spawn: ", GameManager.target_spawn)
		else:
			print("Spawn not found: ", GameManager.target_spawn)

		await get_tree().process_frame

		if GameManager.player and GameManager.player.has_method("set_camera_limits"):
			GameManager.player.set_camera_limits(
				camera_limit_left,
				camera_limit_top,
				camera_limit_right,
				camera_limit_bottom
			)
