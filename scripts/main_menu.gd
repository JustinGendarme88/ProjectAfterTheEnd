extends CanvasLayer

@onready var start_button = $ColorRect/CenterContainer/VBoxContainer/StartButton
@onready var quit_button = $ColorRect/CenterContainer/VBoxContainer/QuitButton
@onready var load_button = $ColorRect/CenterContainer/VBoxContainer/LoadButton

func _ready() -> void:
	visible = true
	GameManager.ui_open = true
	MusicManager.play_menu_music()
	start_button.pressed.connect(_on_start_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	load_button.pressed.connect(_on_load_pressed)

func _on_start_pressed() -> void:
	visible = false
	GameManager.ui_open = false
	GameManager.reset_demo()
	GameManager.change_world("res://scenes/world01.tscn", "StartSpawn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_load_pressed() -> void:
	visible = false
	GameManager.ui_open = false
	SaveManager.load_game()
