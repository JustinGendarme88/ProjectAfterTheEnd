extends Area2D

@export_file("*.tscn") var target_scene: String = ""
@export var target_spawn: String = ""

var changing_scene: bool = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if changing_scene:
		return
	
	if body.name == "Player":
		changing_scene = true
		call_deferred("change_world")

func change_world():
	GameManager.change_world(target_scene, target_spawn)
