extends Area2D

@export var return_point_path: NodePath

var cooldown: bool = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if cooldown:
		return
	
	if body.name != "Player":
		return
	
	if GameManager.get_flag("sword_repaired"):
		return
	
	cooldown = true
	
	if body is CharacterBody2D:
		body.velocity = Vector2.ZERO
	
	var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")
	
	if dialogue_ui and not dialogue_ui.is_open():
		dialogue_ui.show_dialogue("Hero", [
			"I should repair my weapon before going any further."
		])
		await dialogue_ui.dialogue_finished
	
	var return_point = get_node_or_null(return_point_path)
	
	if return_point:
		if body is CharacterBody2D:
			body.velocity = Vector2.ZERO
		
		body.global_position = return_point.global_position
	
	await get_tree().create_timer(1.0).timeout
	cooldown = false
