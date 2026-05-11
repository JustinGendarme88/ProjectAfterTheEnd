extends Area2D

@export_file("*.tscn") var target_scene: String = ""
@export var target_spawn: String = ""

@export var require_karlach_intro: bool = false
@export var blocked_return_point_name: String = "BlockedReturnPoint"

var changing_scene: bool = false
var blocked_message_active: bool = false

func _ready():
	body_entered.connect(_on_body_entered)
	print("Door ready: ", name)

func _on_body_entered(body):
	if changing_scene or blocked_message_active:
		return
	
	if body.name == "Player":

		if require_karlach_intro and not GameManager.get_flag("karlach_intro_done"):
			blocked_message_active = true
			move_player_to_return_point(body)
			show_blocked_message()
			return

		changing_scene = true
		print("Changing to: ", target_scene, " spawn: ", target_spawn)
		call_deferred("change_world")

func move_player_to_return_point(player):
	var return_point = get_parent().find_child(blocked_return_point_name, true, false)

	if return_point:
		player.global_position = return_point.global_position
	else:
		print("Blocked return point not found: ", blocked_return_point_name)

func show_blocked_message():
	var dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")

	if dialogue_ui:
		dialogue_ui.show_dialogue("Hero", [
			"I should talk to Karlach before leaving."
		])

		await dialogue_ui.dialogue_finished

	blocked_message_active = false

func change_world():
	GameManager.change_world(target_scene, target_spawn)
