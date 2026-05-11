extends CanvasLayer

@onready var resume_button = $ColorRect/CenterContainer/VBoxContainer/ResumeButton
@onready var load_button = $ColorRect/CenterContainer/VBoxContainer/LoadButton
@onready var quit_button = $ColorRect/CenterContainer/VBoxContainer/QuitButton

var is_open: bool = false

func _ready() -> void:
	visible = false

	resume_button.pressed.connect(_on_resume_pressed)
	load_button.pressed.connect(_on_load_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _process(_delta: float) -> void:
	var main_menu = get_tree().get_first_node_in_group("main_menu")
	var game_over_ui = get_tree().get_first_node_in_group("game_over_ui")
	var complete_ui = get_tree().get_first_node_in_group("prototype_complete_ui")

	if main_menu and main_menu.visible:
		return

	if game_over_ui and game_over_ui.visible:
		return

	if complete_ui and complete_ui.visible:
		return

	if Input.is_action_just_pressed("pause"):
		toggle_pause()

func toggle_pause() -> void:
	is_open = !is_open
	visible = is_open
	GameManager.ui_open = is_open

func _on_resume_pressed() -> void:
	toggle_pause()

func _on_load_pressed() -> void:
	toggle_pause()
	SaveManager.load_game()

func _on_quit_pressed() -> void:
	get_tree().quit()
