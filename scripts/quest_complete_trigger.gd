extends Area2D

var triggered: bool = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if triggered:
		return
	
	if body.name == "Player":
		triggered = true
		
		var quest_manager = get_tree().get_first_node_in_group("quest_manager")
		
		if quest_manager:
			quest_manager.complete_quest()
		
		var quest_ui = get_tree().get_first_node_in_group("quest_ui")
		
		if quest_ui:
			quest_ui.update_objective()
