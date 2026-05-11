extends CanvasLayer

@onready var objective_label = $Panel/Label
@onready var journal_panel = $JournalPanel
@onready var journal_label = $JournalPanel/JournalLabel

func _ready():
	journal_panel.visible = false
	update_objective()

func _process(_delta):
	var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")
	var main_menu = get_tree().get_first_node_in_group("main_menu")
	var game_over_ui = get_tree().get_first_node_in_group("game_over_ui")
	var pause_menu = get_tree().get_first_node_in_group("pause_menu")

	if main_menu and main_menu.visible:
		return

	if game_over_ui and game_over_ui.visible:
		return

	if pause_menu and pause_menu.visible:
		return

	if dialogue_ui and dialogue_ui.is_open():
		return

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
		journal_label.text += "Current objective :\n" + quest["current_objective"] + "\n\n"
		journal_label.text += "Status: " + quest["status"]

func toggle_journal():
	journal_panel.visible = !journal_panel.visible

func close_journal() -> void:
	journal_panel.visible = false
