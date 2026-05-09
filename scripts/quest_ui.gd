extends CanvasLayer

@onready var objective_label = $Panel/Label
@onready var journal_panel = $JournalPanel
@onready var journal_label = $JournalPanel/JournalLabel

func _ready():
	journal_panel.visible = false
	update_objective()

func _process(_delta):
	if Input.is_action_just_pressed("quest_journal"):
		toggle_journal()

func update_objective():
	var quest_manager = get_tree().get_first_node_in_group("quest_manager")
	
	if quest_manager:
		objective_label.text = "Objective:\n" + quest_manager.get_current_objective() + "\n\n[J] Quest Journal"
		update_journal()

func update_journal():
	var quest_manager = get_tree().get_first_node_in_group("quest_manager")
	
	if quest_manager:
		var quest = quest_manager.active_quest
		
		journal_label.text = "Quest Journal\n\n"
		journal_label.text += "Quest : " + quest["title"] + "\n\n"
		journal_label.text += quest["description"] + "\n\n"
		journal_label.text += "Objectif actuel :\n" + quest["current_objective"] + "\n\n"
		journal_label.text += "Statut : " + quest["status"]

func toggle_journal():
	journal_panel.visible = !journal_panel.visible
