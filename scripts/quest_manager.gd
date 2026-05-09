extends Node

var active_quest = {
	"title": "Find Help",
	"description": "The world has fallen apart. A survivor may know a safe path.",
	"current_objective": "Talk to the survivor near the camp.",
	"status": "Active"
}

func get_current_objective():
	return active_quest["current_objective"]

func set_current_objective(new_objective):
	active_quest["current_objective"] = new_objective

func complete_quest():
	active_quest["status"] = "completed"
	active_quest["current_objective"] = "Quête terminée"
