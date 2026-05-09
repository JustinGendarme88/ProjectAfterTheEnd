extends Node2D

func _ready():
	if GameManager.target_spawn != "":
		var spawn = get_node_or_null(GameManager.target_spawn)
		
		if spawn:
			GameManager.player.global_position = spawn.global_position
			print("Player moved to spawn: ", GameManager.target_spawn)
		else:
			print("Spawn not found: ", GameManager.target_spawn)
