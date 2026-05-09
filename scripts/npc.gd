extends CharacterBody2D

@export var npc_name: String = "Stranger"
@export var dialogue_lines: Array[String] = [
	"You should not have come here..."
]
@export var objective_after_dialogue: String = "Find the ruined bridge"

var player_in_range: bool = false
var has_talked: bool = false

func _ready():
	$Area2D.body_entered.connect(_on_body_entered)
	$Area2D.body_exited.connect(_on_body_exited)

func _process(_delta):
	if player_in_range and Input.is_action_just_pressed("interact"):
		var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")
		
		if dialogue_ui and not dialogue_ui.is_open():
			dialogue_ui.show_dialogue(npc_name, dialogue_lines)

func update_objective_after_dialogue():
	if has_talked:
		return
	
	has_talked = true
	
	var quest_manager = get_tree().get_first_node_in_group("quest_manager")
	
	if quest_manager:
		quest_manager.set_current_objective(objective_after_dialogue)
	
	var quest_ui = get_tree().get_first_node_in_group("quest_ui")
	
	if quest_ui:
		quest_ui.update_objective()

func _on_body_entered(body):
	if body.name == "Player":
		player_in_range = true

func _on_body_exited(body):
	if body.name == "Player":
		player_in_range = false
