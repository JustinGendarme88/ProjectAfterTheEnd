extends CharacterBody2D

@export var npc_name: String = "Stranger"
@export var dialogue_lines: Array[String] = [
	"You should not have come here..."
]
@export var objective_after_dialogue: String = "Repair your sword in the old storage camp."

@export var use_karlach_intro_choices: bool = false

var player_in_range: bool = false
var has_talked: bool = false

func _ready():
	$Area2D.body_entered.connect(_on_body_entered)
	$Area2D.body_exited.connect(_on_body_exited)

func _process(_delta):
	if GameManager.get_flag("final_dialogue_done"):
		return

	if player_in_range and Input.is_action_just_pressed("interact"):
		var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")
		
		if dialogue_ui and not dialogue_ui.is_open():
			if use_karlach_intro_choices:
				if GameManager.get_flag("boss_defeated") and not GameManager.get_flag("final_dialogue_done"):
					start_karlach_final_dialogue(dialogue_ui)
				elif not has_talked:
					start_karlach_intro(dialogue_ui)
				else:
					dialogue_ui.show_dialogue(npc_name, [
						"Remember?",
						"The storage camp is just to the right at the crossroads.",
						"Repair that sword before we go after our prey."
					])
			else:
				dialogue_ui.show_dialogue(npc_name, dialogue_lines)

func start_karlach_intro(dialogue_ui):
	dialogue_ui.show_dialogue(npc_name, [
		"Hey, soldier!",
		"Did you sleep well?"
	])

	await dialogue_ui.dialogue_finished

	dialogue_ui.show_choices(
		"Always.",
		"Yeah, but I could've used a little more sleep.",
		_on_karlach_intro_choice_selected
	)

func _on_karlach_intro_choice_selected(choice_index: int):
	var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")
	
	if dialogue_ui == null:
		return

	if choice_index == 0:
		dialogue_ui.show_dialogue(npc_name, [
			"(Karlach blushes and smiles at the same time.)",
			"Sorry about the temperature...",
			"This damn infernal engine..."
		])
	else:
		dialogue_ui.show_dialogue(npc_name, [
			"Yeah, me too.",
			"This damn infernal engine woke me up two hours ago!"
		])

	await dialogue_ui.dialogue_finished

	dialogue_ui.show_dialogue(npc_name, [
		"Alright, we should get going.",
		"We should take a look at our prey for the day.",
		"But you should repair that sword first.",
		"Go to the storage camp. There's an anvil there you can use.",
		"Remember?",
		"It's just to the right at the crossroads."
	])

	await dialogue_ui.dialogue_finished

	update_objective_after_dialogue()
	GameManager.set_flag("karlach_intro_done", true)

func start_karlach_final_dialogue(dialogue_ui):
	var final_lines: Array[String] = [
		"Nice work, soldier.",
		"That thing was uglier than most of the things crawling around Avernus.",
		"But hey... we survived."
	]

	if GameManager.has_item("cigar"):
		final_lines.append("Wait...")
		final_lines.append("Are those cigars?")
		final_lines.append("You actually found cigars in this hellhole?")
		final_lines.append("Damn. You really know how to make a girl smile.")
		GameManager.remove_item("cigar")
	else:
		final_lines.append("No cigars, no proper drinks, and still somehow... not the worst day I've had.")

	final_lines.append("We should move soon.")
	final_lines.append("It's about time we found our old companions.")
	final_lines.append("Wherever they are... I hope they're still causing trouble.")

	dialogue_ui.show_dialogue(npc_name, final_lines)

	await dialogue_ui.dialogue_finished

	GameManager.set_flag("final_dialogue_done", true)
	GameManager.ui_open = true
	var quest_manager = get_tree().get_first_node_in_group("quest_manager")
	if quest_manager:
		quest_manager.set_current_objective("Demo complete")

	var quest_ui = get_tree().get_first_node_in_group("quest_ui")
	if quest_ui:
		quest_ui.update_objective()

	var complete_ui = get_tree().get_first_node_in_group("prototype_complete_ui")

	if complete_ui:
		complete_ui.show_complete_screen()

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
