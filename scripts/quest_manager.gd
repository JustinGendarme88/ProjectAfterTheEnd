extends Node

var active_quest = {
	"title": "A New Day in Avernus",
	"description": "You wake up once again in the burning lands of Avernus. Karlach seems already awake near the camp.",
	"current_objective": "Talk to Karlach.",
	"status": "Active"
}

func _ready() -> void:
	add_to_group("quest_manager")

func get_current_objective():
	return active_quest["current_objective"]

func set_current_objective(new_objective):
	active_quest["current_objective"] = new_objective
	update_quest_ui()

func complete_quest():
	active_quest["status"] = "Completed"
	active_quest["current_objective"] = "Quest complete"
	update_quest_ui()

func update_quest_ui() -> void:
	var quest_ui = get_tree().get_first_node_in_group("quest_ui")
	if quest_ui:
		quest_ui.update_objective()

func reset_quest() -> void:
	active_quest = {
		"title": "A New Day in Avernus",
		"description": "You wake up once again in the burning lands of Avernus. Karlach seems already awake near the camp.",
		"current_objective": "Talk to Karlach.",
		"status": "Active"
	}
	update_quest_ui()
