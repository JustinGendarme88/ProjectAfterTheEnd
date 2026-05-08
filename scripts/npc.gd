extends CharacterBody2D

@export var npc_name: String = "Stranger"
@export_multiline var dialogue_text: String = "You should not have come here..."

var player_in_range: bool = false

func _ready():
	$Area2D.body_entered.connect(_on_body_entered)
	$Area2D.body_exited.connect(_on_body_exited)

func _process(_delta):
	if player_in_range and Input.is_action_just_pressed("interact"):
		var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")
		
		if dialogue_ui:
			if dialogue_ui.is_open():
				dialogue_ui.hide_dialogue()
			else:
				dialogue_ui.show_dialogue(npc_name + ":\n" + dialogue_text)

func _on_body_entered(body):
	if body.name == "Player":
		player_in_range = true

func _on_body_exited(body):
	if body.name == "Player":
		player_in_range = false
